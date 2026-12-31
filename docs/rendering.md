<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Rendering and formatting

Workflow details for formatting `.scad` sources, running OpenSCAD on macOS, building tracked
distribution artifacts, and handling print-prep files.

## Formatting with scadformat

Run `scadformat` on every `.scad` file you touch, after the edit. Do not hand-format OpenSCAD: no
manual alignment of `=`, no reflowing argument lists, and no adjusting indentation by eye. The
formatter owns all of that.

```sh
scadformat path/to/file.scad   # Formats in place
```

It also reads stdin and writes stdout if you need a diff without touching the file. That form drops
no backup, so prefer it when you only want to check whether a file is already clean.

Version 0.10 is not managed by Homebrew, so the path varies by machine: `~/.bin/scadformat` on the
work MacBook Pro, `~/.local/bin/scadformat` elsewhere. Use whichever exists if it is not on `$PATH`.
It has no `--version`; `--log-level` is the only flag, and it prints its version banner on every
run. A fresh download may still carry a quarantine attribute: `xattr -d com.apple.quarantine <path>`
clears it, and the binary usually arrives already executable.

Formatting in place drops a timestamped `.scadbak` backup beside the file, with no flag to disable
it. These are gitignored and harmless: do not commit one, do not clean them up, and do not flag them
as stale; just leave them be.

The formatter is opinionated and lossy: two-space indent, no column alignment, `for(` with the space
closed up, and wrapped expressions collapsed onto one long line. Do not fight it. Write a comment
that needs to span lines as its own block _above_ the statement, not as a trailing continuation;
trailing comment lines get de-indented to column 0 and end up looking orphaned.

VS Code formats `.scad` on save via the `vaaski.scadformat` extension, so a file the user has open
may already be formatted. Re-run it anyway, since it is idempotent.

## Launching OpenSCAD on macOS

**On macOS, launch OpenSCAD outside the agent sandbox from the first invocation.** This includes
`--version` probes, scratch renders, parameter-validation runs, and the Python build helper that
launches OpenSCAD as a child process. In Codex, run those tool commands with
`sandbox_permissions="require_escalated"` through the normal approval mechanism. An ordinary
Terminal session does not need that tool setting. Do not first try a sandboxed launch or force
Rosetta to work around it: native startup can crash before the model loads, and Rosetta still cannot
obtain the graphics context needed for previews inside the sandbox.

Follow [OpenSCAD launch and troubleshooting](../OPENSCAD.md) for commands, the verified crash cause,
and the checks that distinguish this environment failure from a geometry failure. The build helper
prints a `warning: skipped ...` line for every executable probe that failed before the one it uses;
read it, because a native probe that aborted ahead of a Rosetta success is this sandbox crash.

## CLI renders and build artifacts

OpenSCAD has no CLI symlink; call the binary inside the app bundle:

```sh
/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD -o out.stl part/part.scad
```

Render after changing geometry and confirm the output says `manifold` and `Status: NoError`.
Override variables without editing the file using `-D`:

```sh
/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD -o out.stl -D 'tube_od=25' part/part.scad
```

Write one-off test renders to a scratch directory, not the repo. The `.stl` and `.png` beside each
source are generated distribution files: rebuild them with `.venv/bin/python scripts/build.py`,
inspect the preview, and commit them with every source change. Never edit either generated file by
hand.

The build must report `manifold` and `Status: NoError` before replacing tracked artifacts. It
exports binary STL files and consistent fixed-view catalog previews. If publication fails or you
press Ctrl+C during publication, the build rolls back the replacements. If recovery itself fails or
gets interrupted, the next build stops at any remaining `.<name>.previous.tmp.stl` or
`.<name>.previous.tmp.png` backup. Check the affected files and restore the originals or move the
backups to a safe location before rebuilding.

## The manifold gate and PolySet parts

That status line only appears when OpenSCAD has an actual boolean to compute. A part that is one
primitive, one `rotate_extrude`, or one `linear_extrude` exports as a `PolySet` and prints no
`manifold` line at all, so the build rejects it: the mesh is fine, but the gate has nothing to read.
`.venv/bin/python scripts/overhangs.py part.stl` can still say whether such a mesh is closed,
because it reads the mesh's edges rather than the log. The gate itself is unchanged: it still wants
a boolean. Wrapping the lone child in `union()` or `render()` does not help; the operation has to
have something to do. Two or more operands do it, including the implicit union of two top-level
objects, and so does `hull()` on a single child.

This is not a reason to bolt a dummy operation onto a part. A model made of two stacked or
intersecting solids should be written as the `union()` it already is rather than flattened into one
profile, which is what the foot with post needed. A part that is genuinely one revolved silhouette
(the dowel end cap, had it no bore) has no honest boolean to add, and that is worth raising rather
than papering over.

## Slicer projects, Support Fins, and orientation

The `.3mf` is a Bambu Studio project rather than a mesh export and remains gitignored. The models
are single-material prints, so these files hold only seam and infill preferences: taste that
reasonable people disagree about, not a recipe worth versioning. Slicing is the user's job either
way; if a source change makes an export stale, say so and stop.

Support Fins output is print prep in the same way. The tool bakes breakaway support walls into a
mesh or a Bambu project; it lives outside the repository, in `~/.local/share/support-fins/`, as an
MCP server and a CLI. Its `*-fins*.stl` files and `*.fins-cache/` checkpoints are gitignored, and
`build.py` does not count those STLs as strays. It does not relax [overhang rules](overhangs.md): a
part here is still designed to print without supports.

Model and export every part rightside-up in its intended print-bed orientation whenever possible,
resting on `z = 0` so importing the STL drops straight onto the plate ready to slice without
rotation. Only plate layout (centering, spacing, and multi-copy arrangement) belongs in the slicer;
document the intended print orientation in the part's print notes, especially when a part prints on
a side or inverted face relative to how it is used.
