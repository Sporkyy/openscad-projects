<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Overhangs and mesh checks

Everything in this repository prints without supports, as a design constraint rather than a slicer
setting. Supports on parts this size cost more in scarred surfaces and cleanup than the feature that
needed them is usually worth; design the overhang out rather than printing and supporting it.

## The 45° limit

Consider overhangs on every geometry change, not only on new parts. Adding a chamfer, deepening a
recess, or changing the value of an existing knob can all introduce a face that hangs.

**The limit is 45° from vertical.** A vertical wall is 0°, a flat ceiling is 90°, and anything past
45° wants support. Design sloped faces at 45° or shallower.

## Fixing angles by construction

**Fix the angle by construction, not by the value of a knob.** Write a chamfer so its horizontal run
and vertical rise are the same expression, and a conical lead-in or countersink so its radial change
equals its height:

```openscad
[r - chamfer, 0], [r, chamfer]                              // Rim, always 45 deg
cylinder(d1 = bore_d, d2 = bore_d + 2 * lead_in, h = lead_in) // Funnel, always 45 deg
```

Written that way, the knob changes the size of the feature and never its angle, so no value a reader
picks can turn it into an overhang. A chamfer given an independent width and height is a knob that
can be tuned into a support requirement, and it will be.

## Removing overhangs and print orientation

**Prefer removing the overhang to tolerating it.** A blind bore modelled opening upward has no roof
to bridge; the same bore modelled the other way up bridges its full width. Reach for the arrangement
with nothing hanging before reaching for the one that merely gets away with it. Prefer a chamfer to
a fillet at a bottom rim for the same reason: the fillet leaves the plate tangent to horizontal,
which is the worst overhang in the part, while the chamfer that replaces it is 45° all the way.

**This does not conflict with leaving orientation to the slicer.** Which way up a part is authored
is a source decision, and it should be the way it is meant to print; where it lands on the plate and
how it is arranged there is the slicer's. Model the part in its intended print orientation, choose
that orientation to be the one needing no supports, and say so in the print notes. Then leave
placement alone.

## Verifying meshes

**Verify against the mesh, not by eye.** A surface you reasoned was self-supporting and a surface
that actually is are two different claims, and only the mesh settles which one is in the file.
`scripts/build.py` checks every object it exports and prints a warning naming the steep faces and
their heights, so a normal build already tells you. Read those warnings; do not build past them.

The check only warns. A steep face is a design problem to go back and fix, not a reason to withhold
a correct export, so the artifacts are still written and the build still exits zero. Nothing will
stop you committing a part that needs supports except reading the output.

To check a mesh on its own, or to see the shallow faces the build stays quiet about:

```sh
.venv/bin/python scripts/overhangs.py part/part.stl
```

It groups the downward-facing facets by angle and height, takes the plate plane from the mesh's own
minimum `z` (noting when the bottom does not sit at `z = 0`), ignores the first layer on that plate,
and exits non-zero if anything is past 45°. In the same pass it checks that the mesh is closed
(every edge shared by exactly two facets, wound opposite ways) and exits non-zero for that too. A
facet with no area is counted and then left out of the edge tally: one closes nothing, and counting
it would let a hole look shared.

**A mesh that is not closed is a design problem to go and look at, not a blocker.** Nothing here
gates on it.

Both scripts have tests in `tests/`, run with `.venv/bin/python -m unittest discover -s tests` from
the repository root. The test files put `scripts/` on `sys.path` themselves, so no `PYTHONPATH` is
needed.

Run `.venv/bin/python tests/render_models.py` separately for geometry regressions. It launches
OpenSCAD, writes temporary STLs and checks their geometry and mesh quality. Follow the
[macOS launch rules](rendering.md#launching-openscad-on-macos) for this command too.

## Asserting limits

If a parameter can drive a feature past the 45° limit, or a large value can eat the bed adhesion out
from under a tall part, `assert()` it so the render fails instead of the print. Note the worst
overhang in the print notes whenever anything in the part comes near the limit.

## Temporary exception: front-face openGrid magnet snap

The four relief-slot roofs in `opengrid_magnet_snap/opengrid_magnet_snap_front.scad` are flat at 90°
but span only the 0.6 mm slot width. This exception is approved while slicer orientations and
physical prints are evaluated; it does not relax the 45° rule for any other face or part. Keep the
warning visible in normal builds, keep the exception documented beside the part in
[`opengrid_magnet_snap/README.md`](../opengrid_magnet_snap/README.md), and revisit the geometry and
print notes when the tests establish whether printing as modelled, using supports, or tilting the
part 45° gives the best result.
