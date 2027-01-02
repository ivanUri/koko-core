// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published
// by the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.

//! Which elements a stylesheet replacement can restyle.
//!
//! A rule that is in both snapshots, and keeps its order relative to the other
//! such rules, cannot change the cascade of an element that no other rule
//! matches. So only the rules between the common prefix and the common suffix
//! matter, and each reaches the elements carrying a name its subject requires,
//! plus whatever inherits from them. Anything this cannot prove answers
//! "every element".

use crate::{HasDependencies, Names, StyloStatus, StyloStylesheetInput};

#[derive(Clone, Debug, Eq, PartialEq)]
pub(crate) struct Rule {
    origin: u32,
    /// A change of the sheet's media list changes every rule in it.
    media: String,
    text: String,
}

/// The top-level rules of every enabled document stylesheet, in cascade order.
/// `None` when a shadow tree has its own sheets: `:host` and `::slotted` reach
/// elements by means other than their names.
pub(crate) fn rules(inputs: &[StyloStylesheetInput]) -> Result<Option<Vec<Rule>>, StyloStatus> {
    let mut found = Vec::new();
    for input in inputs {
        if input.scope_id != 0 {
            return Ok(None);
        }
        if input.enabled == 0 {
            continue;
        }
        let origin = input.origin as u32;
        let media = input.media.as_str()?;
        found.extend(
            split(input.css.as_str()?)
                .into_iter()
                .map(|text| Rule {
                    origin,
                    media: media.to_owned(),
                    text,
                }),
        );
    }
    Ok(Some(found))
}

/// The names an element must carry for the change from `old` to `new` to reach
/// it directly. `None` when any element can be reached.
pub(crate) fn subjects(old: &[Rule], new: &[Rule]) -> Option<Names> {
    let prefix = old.iter().zip(new).take_while(|(a, b)| a == b).count();
    let suffix = old[prefix..]
        .iter()
        .rev()
        .zip(new[prefix..].iter().rev())
        .take_while(|(a, b)| a == b)
        .count();
    let mut names = Names::default();
    for rule in old[prefix..old.len() - suffix]
        .iter()
        .chain(&new[prefix..new.len() - suffix])
    {
        add_rule(&rule.text, &mut names)?;
    }
    Some(names)
}

/// Cut a stylesheet into top-level rules, without comments.
fn split(css: &str) -> Vec<String> {
    let mut rules = Vec::new();
    let mut rule = String::new();
    let mut chars = css.chars().peekable();
    let (mut braces, mut parens) = (0usize, 0usize);
    let mut quote = None;
    while let Some(c) = chars.next() {
        if c == '\\' {
            rule.push(c);
            rule.extend(chars.next());
            continue;
        }
        if let Some(end) = quote {
            rule.push(c);
            // An unescaped newline ends a bad string.
            if c == end || c == '\n' {
                quote = None;
            }
            continue;
        }
        if c == '/' && chars.peek() == Some(&'*') {
            chars.next();
            let mut previous = ' ';
            for next in chars.by_ref() {
                if previous == '*' && next == '/' {
                    break;
                }
                previous = next;
            }
            // A comment separates tokens.
            rule.push(' ');
            continue;
        }
        rule.push(c);
        let ended = match c {
            '"' | '\'' => {
                quote = Some(c);
                false
            }
            '(' => {
                parens += 1;
                false
            }
            ')' => {
                parens = parens.saturating_sub(1);
                false
            }
            '{' => {
                braces += 1;
                false
            }
            '}' => {
                braces = braces.saturating_sub(1);
                braces == 0
            }
            ';' => braces == 0 && parens == 0,
            _ => false,
        };
        if ended {
            push(&mut rules, &mut rule);
        }
    }
    push(&mut rules, &mut rule);
    rules
}

fn push(rules: &mut Vec<String>, rule: &mut String) {
    let text = rule.trim();
    if !text.is_empty() {
        rules.push(text.to_owned());
    }
    rule.clear();
}

/// `prelude { body }`, or `None` for anything else.
fn block(rule: &str) -> Option<(&str, &str)> {
    let mut quote = None;
    let mut escaped = false;
    let open = rule.char_indices().find_map(|(at, c)| {
        if escaped {
            escaped = false;
        } else if c == '\\' {
            escaped = true;
        } else if let Some(end) = quote {
            if c == end {
                quote = None;
            }
        } else if c == '"' || c == '\'' {
            quote = Some(c);
        } else if c == '{' {
            return Some(at);
        }
        None
    })?;
    let body = &rule[open + 1..];
    Some((rule[..open].trim(), body.strip_suffix('}').unwrap_or(body)))
}

fn add_rule(rule: &str, names: &mut Names) -> Option<()> {
    if rule.starts_with('@') {
        let keyword: String = rule[1..]
            .chars()
            .take_while(|c| c.is_ascii_alphabetic() || *c == '-')
            .collect::<String>()
            .to_ascii_lowercase();
        return match keyword.as_str() {
            // No computed value depends on these.
            "charset" | "keyframes" | "-webkit-keyframes" | "-moz-keyframes" => Some(()),
            // Conditions only narrow where their rules apply.
            "media" | "supports" => {
                for inner in split(block(rule)?.1) {
                    add_rule(&inner, names)?;
                }
                Some(())
            }
            // `@font-face`, `@layer`, `@import`, `@property`, ...
            _ => None,
        };
    }
    let (prelude, body) = block(rule)?;
    // A nested rule has its own subject.
    if body.contains('{') || prelude.contains('\\') {
        return None;
    }
    // Quoted text holds no selector syntax that matters here.
    let mut quote = None;
    let prelude: String = prelude
        .chars()
        .filter(|&c| match quote {
            Some(end) => {
                if c == end {
                    quote = None;
                }
                false
            }
            None => {
                if c == '"' || c == '\'' {
                    quote = Some(c);
                }
                quote.is_none()
            }
        })
        .collect::<String>()
        .to_ascii_lowercase();
    for complex in HasDependencies::split(&prelude, |c| c == ',') {
        let subject = *HasDependencies::split(complex, |c| c.is_whitespace() || "+~>".contains(c))
            .last()?;
        add_subject(subject, names)?;
    }
    Some(())
}

/// Record one name `compound` requires of the element itself.
pub(crate) fn add_subject(compound: &str, names: &mut Names) -> Option<()> {
    let is_name = |c: char| c.is_ascii_alphanumeric() || c == '-' || c == '_' || !c.is_ascii();
    let name_end = |text: &str| text.find(|c: char| !is_name(c)).unwrap_or(text.len());
    // Lower is more selective: id, class, tag, attribute.
    let mut found: Option<(u8, &str)> = None;
    let mut require = |kind: u8, name| {
        if found.is_none_or(|(best, _)| kind < best) {
            found = Some((kind, name));
        }
    };
    let mut rest = compound;
    while let Some(first) = rest.chars().next() {
        match first {
            '*' => rest = &rest[1..],
            '[' => {
                let end = rest.find(']')?;
                let inner = rest[1..end].trim_start();
                let length = name_end(inner);
                let after = inner[length..].trim_start();
                if length == 0 || (after.starts_with('|') && !after.starts_with("|=")) {
                    return None;
                }
                require(3, &inner[..length]);
                rest = &rest[end + 1..];
            }
            // A pseudo-class only narrows the match, and a pseudo-element is
            // styled from its originating element.
            ':' => {
                let body = rest.trim_start_matches(':');
                let length = name_end(body);
                if &body[..length] == "root" {
                    require(2, "html");
                }
                rest = &body[length..];
                if let Some(inner) = rest.strip_prefix('(') {
                    rest = &inner[HasDependencies::closing(inner)? + 1..];
                }
            }
            _ => {
                let prefix = usize::from(first == '.' || first == '#');
                let body = &rest[prefix..];
                let length = name_end(body);
                if length == 0 || body[length..].starts_with('|') {
                    return None;
                }
                let kind = match first {
                    '#' => 0,
                    '.' => 1,
                    _ => 2,
                };
                require(kind, &body[..length]);
                rest = &body[length..];
            }
        }
    }
    let (kind, name) = found?;
    let set = match kind {
        0 => &mut names.ids,
        1 => &mut names.classes,
        2 => &mut names.tags,
        _ => &mut names.attributes,
    };
    set.insert(name.to_owned());
    Some(())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn delta(old: &str, new: &str) -> Option<Names> {
        let rules = |css| {
            split(css)
                .into_iter()
                .map(|text| Rule { origin: 2, media: String::new(), text })
                .collect::<Vec<_>>()
        };
        subjects(&rules(old), &rules(new))
    }

    fn set(values: &[&str]) -> std::collections::HashSet<String> {
        values.iter().map(|v| v.to_string()).collect()
    }

    #[test]
    fn added_rules_reach_their_subjects() {
        let found = delta(
            "p { color: red }",
            "p { color: red } /* } */ .a > .b:hover::after, #c:not(.d), [data-e] { x: '}' } \
             @media print { nav a { y: 1 } } :root { --z: 1 } @keyframes k { to { top: 0 } }",
        )
        .unwrap();
        assert_eq!(found.classes, set(&["b"]));
        assert_eq!(found.ids, set(&["c"]));
        assert_eq!(found.attributes, set(&["data-e"]));
        assert_eq!(found.tags, set(&["a", "html"]));
    }

    #[test]
    fn unchanged_rules_reach_nothing() {
        assert!(delta("* { x: 1 } .a {}", "* { x: 1 } /* same */ .a {}").unwrap().is_empty());
    }

    #[test]
    fn moved_and_removed_rules_are_reached() {
        let found = delta(".a {} .b {} .c {}", ".b {} .a {} .c {}").unwrap();
        assert_eq!(found.classes, set(&["a", "b"]));
        assert_eq!(delta(".a {} .gone {}", ".a {}").unwrap().classes, set(&["gone"]));
    }

    #[test]
    fn unprovable_changes_reach_everything() {
        for rule in [
            "* { x: 1 }",
            "::before { x: 1 }",
            ":is(.a, .b) { x: 1 }",
            ".a .b, * { x: 1 }",
            ".a\\:b { x: 1 }",
            ".a { & + .b { x: 1 } }",
            "svg|a { x: 1 }",
            "@font-face { font-family: x }",
            "@layer base;",
            "@import url(x.css);",
        ] {
            assert!(delta("", rule).is_none(), "{rule}");
        }
    }
}
