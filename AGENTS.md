<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# AGENTS.md

OpenSCAD sources for 3D-printable parts. Each project has its own directory holding a `.scad` source
per model alongside its generated `.stl`, `.png`, and `README.md`. Parts printed and used together
share a directory; standalone parts get their own. Measured dimensions are top-level variables.

One `.scad` is normally one printable part, except a single object split to fit the bed (keep those
bodies in one source so shared parameters stay aligned, emitted clear of one another). Every `.scad`
stays self-contained: no `include` or `use` across files, even in the same directory; duplicate the
handful of lines instead.

## Reference guides

Detailed rules, commands, examples, and rationale live in `docs/` and top-level subject files:

- [Rendering and formatting](docs/rendering.md): `scadformat`, macOS launch rules, manifold gate,
  PolySet parts, `.3mf`, Support Fins, and orientation.
- [Overhangs and mesh checks](docs/overhangs.md): 45° limit, angles by construction, `overhangs.py`,
  assertions, and the temporary magnet-snap exception.
- [Design conventions](docs/design-conventions.md): caliper inputs, `MARK:` layout, parameter sets,
  rounding defaults, and geometry hygiene.
- [Python and Markdown tooling](docs/tooling.md): pinned `node_modules` and `.venv`, Make targets,
  Ruff, and Pyright.
- [Documentation and licensing](docs/documentation-and-licensing.md): canonical sources, doc levels,
  dual licensing, and SPDX headers.
- [openGrid notes](OPENGRID.md), [Wall Control notes](WALLCONTROL.md), and
  [OpenSCAD launch and troubleshooting](OPENSCAD.md).

## Formatting

Run `scadformat` on every `.scad` file you touch, after the edit; never hand-format OpenSCAD. Check
`$PATH`, then `~/.bin/scadformat` (work MacBook Pro) or `~/.local/bin/scadformat`. Use stdin to
stdout to check cleanly without backups. Leave gitignored `.scadbak` files alone; do not commit,
delete, or flag them. Details: [docs/rendering.md](docs/rendering.md#formatting-with-scadformat).

## Rendering

On macOS, launch OpenSCAD outside the agent sandbox from the first invocation (`--version`, scratch
renders, param validation, and `scripts/build.py`). In Codex, use
`sandbox_permissions="require_escalated"`. See [OPENSCAD.md](OPENSCAD.md) for cause and checks, and
read any `warning: skipped ...` probe lines printed by `build.py`.

Rebuild tracked `.stl` and `.png` files with `.venv/bin/python scripts/build.py`, confirm `manifold`
and `Status: NoError`, inspect regenerated previews, and commit them with source changes. Never edit
generated files by hand; put scratch renders outside the repo. `.3mf` slicer projects and Support
Fins outputs are gitignored print prep, and slicing is the user's job. Model and export every part
in its intended print-bed orientation (`z = 0` on the plate) whenever possible; only plate layout
belongs in the slicer. Details: [docs/rendering.md](docs/rendering.md).

## Overhangs

Every part prints without supports, capped at 45° from vertical. Fix slopes by construction (equal
run and rise on chamfers, radial change equal to height on cones) and check overhangs on every
geometry change. `scripts/build.py` warns on steep faces and mesh defects but still exports; read
its output and verify meshes with `.venv/bin/python scripts/overhangs.py part/part.stl`. `assert()`
parameters that can break 45° or bed adhesion.

Temporary exception: `opengrid_magnet_snap_front.scad` keeps four flat 90° relief-slot roofs over
its 0.6 mm slot width while prints are evaluated. Keep the warning visible and documented beside the
part. Details: [docs/overhangs.md](docs/overhangs.md).

## Design conventions

- Inputs must be caliper-reachable (outside diameters, clear gaps, edge-to-edge spans); derive
  center-to-center and internal dimensions. Caliper sizes and measuring tips live in the part
  README's measuring table, not in `.scad`.
- Use `// MARK: Title` sections in order: `Dimensions`, `Tuning`, external standard, `Derived`,
  `Checks`, geometry. Keep settings terse (unit comment inline, optional hint below).
- Source values are whatever the user printed last: commit them as they stand, never revert or stage
  around them, and never pin them or echoed derived sizes in docs.
- Customizer presets live in `part/part.json` (diff-only quoted strings, four-space indent); place
  `/* [Hidden] */` above interface, derived, and internal constants. `build.py` validates sets
  against `--export-format param`.
- Round exposed vertical edges and wall top edges by default (45° chamfer on bed edges, square or
  45° chamfer on downward air edges, relief cut on seated inside corners, exact standard interfaces,
  skip radii under ~0.5 mm). Each radius needs a knob and `assert()`.
- Guard derived geometry with `assert()`, `echo()` derived values, and avoid coplanar faces in
  unions (overlap solids, loft one `polyhedron`, or cut from one solid). Details:
  [docs/design-conventions.md](docs/design-conventions.md).

## Documentation and licensing

The `.scad` source is canonical. Run a documentation pass after every source change (part README,
comments, `.stl`, `.png`, and top-level card if needed) and keep docs at their proper level.

Dual licence: printable objects and docs (`.scad`, `.stl`, `.png`, `.json` sets, Markdown) are CC BY
4.0; tooling (`scripts/`, `tests/`, `.vscode/`, repo config) is MIT. See [LICENSE](LICENSE). Every
new editable file starts with `SPDX-License-Identifier` (in an HTML comment for Markdown). Details:
[docs/documentation-and-licensing.md](docs/documentation-and-licensing.md).

## Markdown and Python tooling

Run `make format-md` after Markdown edits and `make lint-md` to verify (pinned in `node_modules`;
never global, no `<!-- markdownlint-disable -->`).

Python checks run through `.venv` (`make install`, `make test`, `make lint`, `make typecheck`;
`make bootstrap` installs system packages via `scripts/install-deps.sh`). Run `ruff format` on `.py`
edits, and keep `scripts/lib/install-deps.sh` identical to sibling repos. Details:
[docs/tooling.md](docs/tooling.md).

## Git

Commit and push directly to `origin/main` without asking; never create branches or open pull
requests. Commit each logical change separately with `<gitmoji> <Title>` (imperative, capitalized,
64 chars or fewer excluding emoji, no trailing period), explaining why in the body only when needed.
Ask first before rewriting or discarding history (force-push, `reset --hard`, rebasing pushed
commits, deleting branches, tags, or releases).
