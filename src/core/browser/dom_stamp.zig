//! Version of the DOM state that style queries read.
//!
//! The Stylo adapter keeps what it has read about a node and reuses it until
//! this stamp moves. Every write to that state must call `bump`: tree links,
//! attribute lists, character data, shadow roots, and the element state that
//! selectors match (focus, checkedness, open popovers, the document URL).
//! A write that does not leaves selectors matching the old DOM.
//!
//! One stamp serves the process. A change in another document only costs a
//! re-read.

const std = @import("std");

var stamp: std.atomic.Value(u64) = .init(1);

pub fn bump() void {
    _ = stamp.fetchAdd(1, .monotonic);
}

pub fn current() u64 {
    return stamp.load(.monotonic);
}
