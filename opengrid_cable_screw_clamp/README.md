<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# openGrid multipart cable screw clamp

![Exploded view of the fluted ring nut, threaded fork, and through-mortise openGrid snap](../assets/opengrid-cable-screw-clamp.webp)

| Part               | STL                   | OpenSCAD                  |
| ------------------ | --------------------- | ------------------------- |
| Fluted ring nut    | [STL](clamp_ring.stl) | [Source](clamp_ring.scad) |
| Threaded fork      | [STL](clamp_fork.stl) | [Source](clamp_fork.scad) |
| Full openGrid snap | [STL](clamp_snap.stl) | [Source](clamp_snap.scad) |

A self-contained three-part cable clamp for a
[Full openGrid tile](../OPENGRID.md#full-snap-profile). The two threaded posts and saddle print
sideways so layer lines run straight through the posts and into a centered rectangular tenon; the
tenon superglues into a matching through-mortise inside the snap's solid core, well inboard of the
four flexing arms. A thin beveled collar rests on the tile face so you can pry the snap back out
without pulling on the glued fork.

The fork and ring nut share a matched 2-start 45° trapezoidal thread with no external hardware and
no external ring download. Because the thread has two starts, both split posts engage the ring at
the same height simultaneously and tighten in half as many turns as a single-start nut.

## Assembly

1. Dry-fit the fork's tenon into the snap's through-mortise to confirm a snug slip fit before
   opening the glue.
2. Apply a small amount of cyanoacrylate superglue to the tenon faces and the flat saddle shoulder
   around it, then seat the fork squarely into the snap's front face. Alternatively, seat the joint
   dry and wick thin cyanoacrylate from the open back of the mortise.
3. Wait for the glue to cure, press the assembled snap into a Full openGrid tile, lay the cable in
   the slot, and start the ring nut by hand from either side.

The symmetric funnels on both ends of `clamp_ring` make it reversible, so there is no wrong side up
when working blindly behind a desk. Because the through-mortise opens out the back face of the snap,
trapped air cannot push the tenon back out of wet glue.

## Measure and tune

| Input         | Where to measure                                                      | Caliper |
| ------------- | --------------------------------------------------------------------- | ------- |
| `cable_gap`   | Across the widest cable or bundle that has to pass between the posts  | 6 in    |
| `post_length` | How much height the cable and the ring need together above the saddle | 6 in    |

In `clamp_snap.scad`, `fit_clearance` controls the slip fit around the tenon; increase it if dry
fitting binds or decrease it if the joint feels sloppy. `lip_thickness` sets how far the pry collar
stands proud of the tile, `lip_corner_radius` rounds its outer corners, `bed_chamfer` relieves
first-layer squish on the plate edge, and `mortise_lead_in` bevels the front mouth for easier
insertion and glue relief.

In `clamp_fork.scad`, `saddle_height` adjusts the base thickness beneath the cable, `saddle_radius`
rounds the inside corners at the post roots, `tenon_corner_chamfer` relieves the tenon's bed edge
and leaves narrow corner glue channels, and `tenon_tip_chamfer` eases insertion into the mortise.

In `clamp_ring.scad`, `thread_clearance` adds radial play to the female thread; increase it in small
steps if the ring starts but binds, or decrease it if the fit feels loose. `ring_height` sets the
engaged thread length, `ring_od` stays under the openGrid pitch so neighboring cells stay clear,
`grip_count` and `grip_depth` shape the rounded vertical finger flutes (set both to zero for a
smooth ring), `inner_lead_in` opens both ends for easier thread starts, and `outer_chamfer` fades
the flutes cleanly into circular bearing rims.

Because the thread dimensions are shared across `clamp_fork.scad` and `clamp_ring.scad` inside their
hidden interface sections, keep both files matched if you ever change the thread profile itself.
Note that this matched 2-start 45° thread does not interchange with Tim's single-start 60° rings.

## Printing

Print all three pieces as exported, without supports; the steepest downward faces on every part stay
at or under 45° from vertical.

- `clamp_snap.stl` prints collar-down so its four relief slots and centered through-mortise open
  upward without any bridged ceilings.
- `clamp_fork.stl` prints sideways on a flat cut through the tenon, saddle, and both posts, keeping
  the thread axis parallel to the build plate so layer lines run along the posts.
- `clamp_ring.stl` prints upright with either chamfered rim on the plate.

Check the first printed trio for tenon slip fit, ring thread feel, and tile retention before
printing a batch. Physical fit, superglue bond life, and load capacity remain untested on the
revised geometry.

The snap adapts the [openGrid adhesive snap](../opengrid_adhesive_snap/README.md) from this
repository. The full snap profile derives from David D's openGrid and mitufy's CC BY 4.0 library,
retaining the gabled relief groove while adding a thin pry collar and a centered through-mortise for
the glued fork.
