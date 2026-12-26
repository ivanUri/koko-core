# Web API module architecture

This directory is the canonical home for handwritten Web API implementations.

## Ownership rules

- Each handwritten API belongs to the narrowest Web Platform domain folder
  (`dom`, `event`, `html`, `fileapi`, `storage`, `workers`, `url`, `webcrypto`,
  and so on).
- `generated/` contains generated runtime stubs and `types/` contains structural
  WebIDL declarations. Generated files do not become handwritten owners.
- `catalog.zig` is the only handwritten registration catalog. It may import
  domain modules, but domain modules must not import `modules/base`.
- New handwritten code must be placed in its domain folder at creation time;
  `modules/base` is intentionally retired.

The compatibility inventory and reports use these canonical paths as owner
identities, so moving an owner requires updating the inventory and rerunning the
structural audit.
