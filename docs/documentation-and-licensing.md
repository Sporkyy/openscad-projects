<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Documentation and licensing

Where documentation lives, how to keep it aligned with OpenSCAD sources, and how the repository's
dual licence applies.

## Canonical source and documentation passes

The OpenSCAD source is canonical. Documentation follows the behavior and parameters defined by the
code, so treat a mismatch as stale documentation unless the requested design behavior clearly says
otherwise.

After every source change, make a dedicated documentation pass. Check each item that needs to follow
the new code:

- The part's `README.md` (measuring instructions, tuning guidance, derived-value descriptions, and
  print notes).
- Source comments and `// MARK:` sections.
- The generated `.stl` mesh and `.png` preview image.
- The top-level [`README.md`](../README.md) catalogue card, if the summary or links changed.

## Documentation levels

Documentation is placed by how long a fact outlives the thing it describes:

- **Top-level [`README.md`](../README.md) is a catalogue.** One card per project: preview, links,
  and a few sentences saying what the part is and when to reach for it. It must stay scannable as
  parts accumulate, so nothing longer than a card goes here.
- **A `README.md` beside the part** carries the full treatment: measuring table, tuning guidance,
  and print notes. Every project directory has one when explanations run past a card; do not add an
  empty file for a genuinely trivial part just for symmetry. A card links to the README and stops
  repeating it. Where a directory holds several parts, one README covers them as the system they
  are.
- **Top-level subject files** hold knowledge that spans parts and outlives any of them, such as an
  external system's dimensions, its licence, and the conventions for building against it.
  [`OPENGRID.md`](../OPENGRID.md) and [`OPENSCAD.md`](../OPENSCAD.md) live there. Put facts there
  once and link to them rather than restating them in each part.
- **`docs/` guides** hold repository-wide workflow, design, and tooling rules linked from
  [`AGENTS.md`](../AGENTS.md), keeping the auto-loaded instructions file compact.

Record corrections, not just conclusions. A subject file should explain which plausible assumptions
turned out to be wrong and what the right answer was, because that is what a reader cannot re-derive
from the finished geometry and is most likely to get wrong twice.

## Dual licensing and SPDX headers

Two licences apply, split by what a file is rather than where it sits:

- **CC BY 4.0** for printable objects and their documentation, including `.scad`, `.stl`, `.png`,
  `.json` parameter sets, every Markdown document, and other design artifacts.
- **MIT** for software and repository tooling, including `scripts/`, `tests/`, `.vscode/`, and
  repository configuration.

The lists are inclusive, not exhaustive; [`LICENSE`](../LICENSE) explains the boundary and upstream
attributions. Every new editable file gets an `SPDX-License-Identifier` line first, or immediately
after a shebang. Put it in an HTML comment at the top of Markdown. Do not paper over the split by
relicensing one side to match the other.
