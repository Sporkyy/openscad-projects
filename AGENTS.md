<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# AGENTS.md

OpenSCAD source for 3D-printable parts. Each project has its own directory, holding a `.scad` file
per model alongside its generated `.stl` and `.png` distribution files. Parts that are printed and
used together belong in one directory; a part that stands alone gets its own. Measured dimensions
are top-level variables in the source.

One `.scad` is normally one printable part. The exception is a model that is a single object split
into pieces to fit the bed: its pieces share every parameter and have to agree with each other to
assemble, so they stay in one source and export as separate bodies in one `.stl`. Splitting those
across files would only invite them to drift apart. Emit the bodies clear of one another and leave
the arrangement to the slicer.

Every `.scad` stays self-contained — no `include` or `use` across files, even between parts sitting
in the same directory. Duplicate the handful of lines instead. Each source is meant to be downloaded
on its own and render.

## Formatting

Run `scadformat` on every `.scad` file you touch, after the edit. Do not hand-format OpenSCAD — no
manual alignment of `=`, no reflowing argument lists, no adjusting indentation by eye. The formatter
owns all of that.

```sh
scadformat path/to/file.scad   # Formats in place
```

It also reads stdin and writes stdout if you need a diff without touching the file — and that form
drops no backup, so prefer it when you only want to check whether a file is already clean.

v0.10, not managed by Homebrew, so the path varies by machine: `~/.bin/scadformat` on the work
MacBook Pro, `~/.local/bin/scadformat` elsewhere. Use whichever exists if it isn't on `$PATH`. It
has no `--version`; `--log-level` is the only flag, and it prints its version banner on every run. A
fresh download may still carry a quarantine attribute — `xattr -d com.apple.quarantine <path>`
clears it, and the binary usually arrives already executable.

Formatting in place drops a timestamped `.scadbak` backup beside the file, with no flag to disable
it. These are gitignored and harmless — do not worry about them. Don't commit one, don't clean them
up, and don't flag them as stale; just leave them be.

The formatter is opinionated and lossy: two-space indent, no column alignment, `for(` with the space
closed up, and it collapses wrapped expressions onto one long line. Don't fight it. Write a comment
that needs to span lines as its own block _above_ the statement, not as a trailing continuation —
trailing comment lines get de-indented to column 0 and end up looking orphaned.

VS Code formats `.scad` on save via the `vaaski.scadformat` extension, so a file the user has open
may already be formatted. Re-run it anyway — it's idempotent.

## Rendering

**On macOS, launch OpenSCAD outside the agent sandbox from the first invocation.** This includes
`--version` probes, scratch renders, parameter-validation runs, and the Python build helper that
launches OpenSCAD as a child process. In Codex, run those tool commands with
`sandbox_permissions="require_escalated"` through the normal approval mechanism. An ordinary
Terminal session does not need that tool setting. Do not first try a sandboxed launch or force
Rosetta to work around it: native startup can crash before the model loads, and Rosetta still cannot
obtain the graphics context needed for previews inside the sandbox.

Follow [OpenSCAD launch and troubleshooting](OPENSCAD.md) for commands, the verified crash cause,
and the checks that distinguish this environment failure from a geometry failure. The build helper
prints a `warning: skipped …` line for every executable probe that failed before the one it uses;
read it, because a native probe that aborted ahead of a Rosetta success is this sandbox crash.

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
exports binary STL files and consistent fixed-view catalog previews. A failed build must leave the
last known-good artifacts intact.

That status line only appears when OpenSCAD has an actual boolean to compute. A part that is one
primitive, one `rotate_extrude`, or one `linear_extrude` exports as a `PolySet` and prints no
`manifold` line at all, so the build rejects it — the mesh is fine, but the gate has nothing to
read. `.venv/bin/python scripts/overhangs.py part.stl` can still say whether such a mesh is closed,
because it reads the mesh's edges rather than the log. The gate itself is unchanged: it still wants
a boolean. Wrapping the lone child in `union()` or `render()` does not help; the operation has to
have something to do. Two or more operands do it, including the implicit union of two top-level
objects, and so does `hull()` on a single child.

This is not a reason to bolt a dummy operation onto a part. A model made of two stacked or
intersecting solids should be written as the `union()` it already is rather than flattened into one
profile, which is what the foot with post needed. A part that is genuinely one revolved silhouette —
the dowel end cap, had it no bore — has no honest boolean to add, and that is worth raising rather
than papering over.

The `.3mf` is a Bambu Studio project rather than a mesh export and remains gitignored. The models
are single-material prints, so these files hold only seam and infill preferences — taste that
reasonable people disagree about, not a recipe worth versioning. Slicing is the user's job either
way: if a source change makes an export stale, say so and stop.

Support Fins output is print prep in the same way. The tool bakes breakaway support walls into a
mesh or a Bambu project; it lives outside the repository, in `~/.local/share/support-fins/`, as an
MCP server and a CLI. Its `*-fins*.stl` files and `*.fins-cache/` checkpoints are gitignored, and
`build.py` does not count those STLs as strays. It does not relax **Overhangs** below: a part here
is still designed to print without supports.

Finished-part geometry belongs in OpenSCAD; build-plate placement and print orientation belong in
the slicer. Do not change or flag source geometry merely because a slicer may initially place it in
an inconvenient orientation. Document an orientation when it is useful, but treat rotating the
finished model for printing as a slicer concern.

## Overhangs

Everything here prints without supports, and that is a design constraint rather than a slicer
setting. Supports on a part this size cost more in scarred surfaces and cleanup than the feature
that needed them is usually worth. Design the overhang out; do not print it and support it.

Consider overhangs on every geometry change, not only on new parts. Adding a chamfer, deepening a
recess, or changing the value of an existing knob can all introduce a face that hangs.

**The limit is 45° from vertical.** A vertical wall is 0°, a flat ceiling is 90°, and anything past
45° wants support. Design sloped faces at 45° or shallower.

**Fix the angle by construction, not by the value of a knob.** Write a chamfer so its horizontal run
and vertical rise are the same expression, and a conical lead-in or countersink so its radial change
equals its height:

```openscad
[r - chamfer, 0], [r, chamfer]                              // Rim, always 45 deg
cylinder(d1 = bore_d, d2 = bore_d + 2 * lead_in, h = lead_in) // Funnel, always 45 deg
```

Written that way the knob changes the size of the feature and never its angle, so no value a reader
picks can turn it into an overhang. A chamfer given an independent width and height is a knob that
can be tuned into a support requirement, and it will be.

**Prefer removing the overhang to tolerating it.** A blind bore modelled opening upward has no roof
to bridge; the same bore modelled the other way up bridges its full width. Reach for the arrangement
with nothing hanging before reaching for the one that merely gets away with it. Prefer a chamfer to
a fillet at a bottom rim for the same reason — the fillet leaves the plate tangent to horizontal,
which is the worst overhang in the part, while the chamfer that replaces it is 45° all the way.

**This does not conflict with leaving orientation to the slicer.** Which way up a part is authored
is a source decision, and it should be the way it is meant to print; where it lands on the plate and
how it is arranged there is the slicer's. Model the part in its intended print orientation, choose
that orientation to be the one needing no supports, and say so in the print notes. Then leave
placement alone.

**Verify against the mesh, not by eye.** A surface you reasoned was self-supporting and a surface
that actually is are two different claims, and only the mesh settles which one is in the file.
`scripts/build.py` checks every object it exports and prints a warning naming the steep faces and
their heights, so a normal build already tells you. Read those warnings; do not build past them.

The check only warns. A steep face is a design problem to go back and fix, not a reason to withhold
a correct export, so the artifacts are still written and the build still exits zero. Nothing will
stop you committing a part that needs supports except reading the output.

**Temporary exception — front-face openGrid magnet snap.** Its four relief-slot roofs are flat at
90° but span only the 0.6 mm slot width. The exception is approved while slicer orientations and
physical prints are evaluated; it does not relax the 45° rule for any other face or part. Keep the
warning visible in normal builds, keep the exception documented beside the part, and revisit the
geometry and print notes when the tests establish whether printing as modelled, using supports, or
tilting the part 45° gives the best result.

To check a mesh on its own, or to see the shallow faces the build stays quiet about:

```sh
.venv/bin/python scripts/overhangs.py part/part.stl
```

It groups the downward-facing facets by angle and height, ignores the first layer on the plate, and
exits non-zero if anything is past 45°. In the same pass it checks that the mesh is closed — every
edge shared by exactly two facets, wound opposite ways — and exits non-zero for that too. A facet
with no area is counted and then left out of the edge tally: one closes nothing, and counting it
would let a hole look shared.

**A mesh that is not closed is a design problem to go and look at, not a blocker.** Nothing here
gates on it.

Both scripts have tests in `tests/`, run with `.venv/bin/python -m unittest discover -s tests` from
the repository root. The test files put `scripts/` on `sys.path` themselves, so no `PYTHONPATH` is
needed.

**Assert what a knob can break.** If a parameter can drive a feature past the limit, or a large
value can eat the bed adhesion out from under a tall part, `assert()` it so the render fails instead
of the print. Note the worst overhang in the print notes whenever anything in the part comes near
the limit.

## Documentation

The OpenSCAD source is canonical. Documentation follows the behavior and parameters defined by the
code, so treat a mismatch as stale documentation unless the requested design behavior clearly says
otherwise.

After every source change, make a dedicated documentation pass. Check the README, source comments,
measuring instructions, tuning guidance, derived-value descriptions, print notes, generated STL, and
preview image for content that needs to follow the new code.

Documentation sits at three levels, and the test for which level something belongs at is how long it
outlives the thing it describes.

- **The top-level `README.md` is a catalogue.** One card per project: preview, links, and a few
  sentences saying what the part is and when to reach for it. It has to stay scannable as parts
  accumulate, so nothing longer than a card goes here.
- **A `README.md` beside the part** carries the full treatment — measuring table, tuning guidance,
  print notes — and GitHub renders it when you browse into the directory. Every project directory
  has one, because every explanation here ran past what a card can hold; a genuinely trivial part
  could still live on its card alone, so do not add an empty file for symmetry. A card links to the
  README and stops repeating it. Where a directory holds several parts, one README covers them as
  the system they are.
- **A top-level subject file** holds knowledge that spans parts and outlives any of them — an
  external system's dimensions, its licence, the conventions for building against it. `OPENGRID.md`
  is the first. Put facts there once and link to them rather than restating them in each part that
  uses them.

Two licences apply, split by what a file is rather than where it sits. Printable objects and their
documentation — including `.scad`, `.stl`, `.png`, every Markdown document, and other design
artifacts — are CC BY 4.0. Software and repository tooling — including `scripts/`, `tests/`,
`.vscode/`, and repository configuration — are MIT. The lists are inclusive, not exhaustive;
`LICENSE` explains the boundary. Every new editable file gets an `SPDX-License-Identifier` line
first, or immediately after a shebang. Put it in an HTML comment at the top of Markdown. Do not
paper over the split by relicensing one side to match the other.

Record the corrections, not just the conclusions. A subject file should say which plausible
assumptions turned out to be wrong and what the right answer was, since that is the part a reader
cannot re-derive from the finished geometry and is the part most likely to be got wrong twice.

## Markdown

**Prettier formats, markdownlint checks — the same setup as every sibling repo.** Both are pinned in
`package.json`/`package-lock.json` and run from `node_modules` (`make md-tools` runs `npm ci`);
never a global `prettier` or `markdownlint`. After every Markdown edit, from the repository root:

```sh
make format-md   # Prettier rewrites, then markdownlint --fix
make lint-md     # Both check; make lint includes it
```

Prettier owns layout: prose wrapped at 100 columns (`proseWrap: "always"`), tables aligned, list
markers consistent. Do not wrap or align by hand, and do not add another Markdown formatter.
`.prettierignore` limits Prettier to `*.md`, so `.scad`, Python, and JSON stay with their own tools.
`.markdownlint.jsonc` extends `markdownlint/style/prettier`, which turns off the layout rules a
formatter owns, so the command line, the editor, and Prettier agree. It used to hold a hand-wrapped
80-column line-length rule; Prettier's wrap replaced it.

**Everything else stays on, and the fix is the document rather than the rule.** Do not reach for
`<!-- markdownlint-disable -->` to quiet a finding. A heading that skipped a level is a structure
problem, and a fence with no language is one GitHub cannot highlight; fix both in the source. Code
blocks here are fenced, and the config fixes that style too, so an indented block is a finding
rather than a silent new baseline for the check. `markdownlint --fix` only handles a mechanical
subset, so treat what remains as a review list.

## Python

The tooling lives in a venv, and `make` is how it is reached. `make install` builds `.venv` from
Homebrew's `python@3.14` — pinned by path rather than taken from whatever `python3` the PATH offers,
since macOS ships its own — and then installs `requirements-dev.txt`. It is safe to re-run, and
re-running it is how a change to that file reaches the venv; `make reset-venv` starts over. The VS
Code task of the same name does the same thing for a fresh clone.

`make bootstrap` first installs missing system packages (`make system-deps`). Declare requirements
in `scripts/install-deps.sh`; keep `scripts/lib/install-deps.sh` identical to the sibling repos'
copies.

`test`, `lint` and `typecheck` all depend on `install`, so a fresh clone can run any of them first
and get the venv built rather than `No such file or directory` from a path that is not there yet.
Once the venv holds what the requirements file names, that dependency costs a pip call and nothing
else.

```sh
make install    # Builds .venv and installs requirements-dev.txt
make test       # .venv/bin/python -m unittest discover -s tests
make lint       # ruff check . and ruff format --check .
make typecheck  # pyright, against the [tool.pyright] bar
```

**The venv is where the versions are pinned.** `ruff` and `pyright` come from `requirements-dev.txt`
rather than from Homebrew, and they are pinned there with `==` rather than `>=`, so the version a
finding comes from is the one this repository names. A floor is not a pin: two machines installing a
month apart resolve a floor to different versions, which is the same drift the named rule set in
`pyproject.toml` exists to keep out. Raise a version deliberately and `make install` carries it in.
The scripts themselves need neither, but everything Python goes through `.venv` anyway — the build
tasks, the tests, the lint, and the editor — so the interpreter that builds a model is the one that
analyses the code building it. Nothing needs activating: every entry point names the interpreter by
path, and neither script carries a shebang or an executable bit, so there is one answer to which
Python runs them. A fresh clone runs the venv task once first.

`ruff format` is the Python counterpart of `scadformat` and Prettier: run it on every `.py` file you
touch, and let it own the wrapping rather than setting a column by eye. All of them are clean today,
so a finding means the edit in front of you.

**Ruff reads Markdown as well**, which is why `ruff format --check .` counts several times as many
files as there are `.py` files here — the file set includes `.md`. It said 18 until a new project
README made it 19, which is why this no longer names the number. It would format a Python code fence
if a document ever grew one, and none here has. A repository that hits trouble with that can exclude
the offender, which is why `linux-scripts` excludes its `AGENTS.md`.

**The rule set is pinned rather than inherited.** `[tool.ruff.lint] select` names every family that
runs, because ruff's default set changes between releases, and an upgrade quietly widening it is
what leaves unrelated findings sitting in a repository.

**`target-version` is the floor, not the interpreter in front of you.** The test modules put their
context managers in parentheses, which is specified in 3.10. It is pinned there so `pyupgrade` never
rewrites the code to syntax an older `python3` could not run. `[tool.pyright]` carries the same
number for the same reason.

**Every ignore carries its reason.** `RUF001`–`RUF003` are off because the reports and the prose use
`–`, `—`, `°` and `×` on purpose. `PERF203` and `PERF401` are off because both findings land in
`build.py`'s bookkeeping over a dozen files, where the rule's advice costs more than it buys: the
rollback loop has to attempt every artifact even when one fails, and the staging loop appends as it
goes so the `finally` can clean up after a build that only half-staged. `E402` is off for
`tests/*.py` alone, because those modules have to put `scripts/` on `sys.path` before they can
import what they test — answered once in the config rather than with a `noqa` on each import.

**Pylance's bar lives in `pyproject.toml`, not in `.vscode/settings.json`.** A pyright config file
wins over any `python.analysis.*` setting, so it is the one place the editor and a pyright CLI both
read. `.vscode/settings.json` keeps only what has no pyright equivalent: which interpreter to start
from, which environment manager to use, and the test runner's
`.venv/bin/python -m unittest discover -s tests`, the same command this file documents.

**`extraPaths` is what resolves the test imports.** The test modules import `build` and `overhangs`
by bare name, after putting `scripts/` on `sys.path` at run time — a call the analyser does not run,
so without the entry it reports both imports as unresolved. Setting `python.analysis.extraPaths`
would do the same job in the editor, which is the whole reason the bar is not set there: the one
place the CLI and the editor agree is the config file.

## Design conventions

- Measurements come from calipers, so parameters must be things a caliper can reach: outside
  diameters, clear gaps, edge-to-edge spans. Never ask for a center-to-center distance or any
  dimension inside a hollow solid — derive those instead.
- Every measured parameter names the caliper that reaches it, in the Caliper column of the part
  README's measuring table. Capacity is what the tool is sold by and it reads nothing past that: 6
  in is 150 mm, 8 in is 200 mm, 12 in is 300 mm. State the smallest size that covers the values the
  part is sized for, in inches, since that is the size printed on the tool. A value sitting within
  about 5 mm of a capacity calls for the next size up, because the jaws run out before the scale
  does. This is a sanity check as much as a shopping list: a parameter whose value needs a bigger
  caliper than the reader owns was measured some other way, and a measurement taken some other way
  is how the wrong dimension gets entered.
- Caliper sizes and measuring tips — which jaws, where to take the reading, which of several
  readings to keep — live in the part's README, not in the source. The source declares the measured
  inputs; the README says how to take them. Repeating that guidance in every `.scad` only gives it a
  second copy to drift. A source comment says what a parameter is when its name leaves that unclear,
  and stops there.
- Sections are `// MARK: Title` comments in Title Case, followed by a blank line, the same house
  style as the sibling userscripts and userstyles repos. In order: `Dimensions`, `Tuning`, any
  external standard (`openConnect Interface`), `Derived`, `Checks`, then the geometry sections.
- `Dimensions` holds what a user edits most — the measured inputs, plus the few sizing choices
  changed on nearly every print — together at the top so editing is fast. `Tuning` follows, its
  groups ordered by how often they change.
- Settings are terse. Each group gets at most one comment line above it and one parenthesised hint
  line below it, `// (Zero is a press fit)`; each value gets a trailing unit and, only if its name
  leaves it unclear, a few words: `// mm, over the threads`. Reasoning and caveats go in the README.

  ```openscad
  // MARK: Dimensions

  // Measure the device with calipers
  item_width = 58; // mm
  item_depth = 22.4; // mm
  // (Do not add clearance here; tune the knobs below instead)
  ```

- **The values in a source are whatever the user printed last**, not a reference design, and they
  change all the time. Commit them as they stand: never revert, hold back, or stage around a value
  the user changed. Do not pin them in documentation either — no "defaults to", no "ships sized
  for", no derived sizes copied out of the `echo`. A measured device is kept as a named parameter
  set instead, because a measured device does not change.
- **Parameter sets** are OpenSCAD's Customizer presets: a JSON file beside the source with the same
  base name, `part/part.json`, holding one named set per device. The app lists them in the
  Customizer's dropdown, and `-p part/part.json -P "Set name"` renders one from the command line.
  `openconnect_item_holder` is the first. Things learned setting it up:
  - A set holds only the values that differ between devices; the rest come from the source.
  - Write values as quoted strings and indent four spaces, the way the app saves the file, so a save
    from the Customizer does not rewrite every line.
  - A misspelled `-P` name renders the source's own values with no warning. Check an echoed value.
    So does a misspelled parameter inside a set, and a value that does not parse, like `"abc"` for a
    number or `"1"` for a boolean. `build.py` checks every set against the source's
    `--export-format param` listing and fails on either, since nothing else would.
  - The Customizer lists every top-level literal before the first module, standard dimensions
    included. A `/* [Hidden] */` line after the settings hides everything below it.
  - JSON cannot carry an SPDX line, and a save from the app would drop any extra key, so `LICENSE`
    names parameter sets as designs instead.
  - `build.py` builds the source's own values as `part.stl` and `part.png`, then each set as
    `part_<set>.stl` and `.png`, the set's name lowercased with every run of other characters turned
    to `_`. All of them are tracked artifacts. The source's own pair usually duplicates whichever
    set was printed last; that is expected. The source still renders without the JSON, which keeps
    every `.scad` self-contained.
  - Renaming or deleting a set leaves its old pair behind. The build warns about any STL or PNG in
    the folder that no source or set produces; delete those by hand with the JSON change.
- **Round corners by default.** Every exposed vertical edge and every top edge of a wall gets a
  radius; both are free to print. The exceptions:
  - An edge on the bed gets a 45° chamfer, not a round. A round starts out tangent to the plate, the
    worst overhang there is, and it fights elephant's foot.
  - A downward-facing edge in the air stays square or gets a 45° chamfer. Rounding the underside of
    a ledge or roof sweeps through every angle past 45°.
  - An inside corner that something seats in gets a relief cut, not a fillet, or the seated part
    rides up on it. An inside corner nothing seats in may take a fillet, and is stronger for it.
  - An interface stays exactly as its standard draws it: openConnect slots, openGrid snaps, and any
    face that has to bear flat on something.
  - A radius under about 0.5 mm prints as a sharp corner anyway, so skip it.

  Each radius gets a knob and an `assert()` that keeps it inside the material it rounds, and the
  mesh check after it, since every rounding is one more cut that can leave slivers.

- Guard derived geometry with `assert()` for interferences and overhangs, and `echo()` the derived
  values so they can be sanity-checked against the physical part before printing.
- No two solids in a union may present a face in the same plane. Coincident faces leave the boolean
  a seam to pad with zero-area facets, and the export comes out with edges only one facet uses.
  Either bury that plane by overlapping the solids, the way `post_overlap` does in `foot_with_post`,
  or express the part as one solid with its shape cut out of it, which is what the corner block
  sleeve became — `.venv/bin/python scripts/overhangs.py part.stl` is what says so.
- Sloped faces stay at or under 45° from vertical so the part prints without supports, and the angle
  is fixed by how the geometry is written rather than by the value of a knob. See **Overhangs**
  above.

## Git

Commit and push without asking. Both are pre-authorized for routine work on this repo: staging
files, committing, and pushing to `origin/main` (the branch tracks it, and working directly on
`main` is fine here).

Never create a feature branch or open a pull request. This is a personal project on a private remote
with no review flow, so every change lands on `main` directly. This overrides any default policy
about branching before committing to the default branch — do not branch, and do not ask whether to.

Commit each logical change as you finish it rather than batching unrelated work. Subject line is
`<gitmoji> <Title>`, imperative and capitalized, 64 chars or fewer excluding the emoji, no trailing
period — e.g. `✨ Add tube coupler`. Common ones: ✨ feature, 🐛 fix, ♻️ refactor, 📝 docs, 🎨
formatting, 🔧 config, 🔥 remove. Add a body only when the subject needs explaining, and write it
about why, not what.

Still ask first for anything that rewrites or discards history: force-push, `reset --hard`, rebasing
pushed commits, deleting branches, or tags and releases.
