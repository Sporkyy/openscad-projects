<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Cereal box elevated floor

[![Cereal box elevated floor preview](cereal_box_elevated_floor.png)](cereal_box_elevated_floor.stl)
[![Cereal box hygrometer mount preview](cereal_box_hygrometer_mount.png)](cereal_box_hygrometer_mount.stl)

| Part             | STL                                    | OpenSCAD                                   |
| ---------------- | -------------------------------------- | ------------------------------------------ |
| Elevated floor   | [STL](cereal_box_elevated_floor.stl)   | [Source](cereal_box_elevated_floor.scad)   |
| Hygrometer mount | [STL](cereal_box_hygrometer_mount.stl) | [Source](cereal_box_hygrometer_mount.scad) |

A two-part insert for 4 L cereal boxes that narrow gradually toward the rear with grip ribs (rather
than stepping in suddenly). Pour loose silica desiccant into the bottom of the box under the floor;
the straight ventilation slots let air circulate while trapping beads below, and the original cereal
box lid keeps the spool sealed.

Six hollow legs stand inside the box's bottom corner fillet and accept TPU feet printed from
[`foot_with_post`](../foot_with_post/README.md) to damp drops and resist slipping. Longitudinal and
transverse stiffening ribs link the legs directly beneath the spool rims, and 45° root gussets flare
each leg into the floor plate for impact resistance. A separate bracket for a standard rectangular
mini hygrometer prints flat on its front face and slides into a 45° dovetail slot at the narrow rear
end without glue or fasteners.

## Assembly

1. Print six TPU feet from the `Cereal box elevated floor` parameter set in
   [`foot_with_post.json`](../foot_with_post/foot_with_post.json)
   ([STL](../foot_with_post/foot_with_post_cereal_box_elevated_floor.stl)); if you customize the
   floor's leg sockets or foot size, match `socket_d`, `socket_depth`, and `foot_d` in
   [`foot_with_post`](../foot_with_post/README.md) and keep `post_h` slightly shorter than
   `leg_socket_depth` so each foot shoulder seats against its leg.
2. Push one TPU foot into each hollow leg socket until the shoulder seats firmly.
3. Snap the rectangular mini hygrometer into `cereal_box_hygrometer_mount` from the front face so
   its bezel rests flush against the outer border and its side clips engage behind the front lip.
4. Slide the hygrometer mount's dovetail tenon into the narrow rear end of the floor until it
   reaches the stop, with the hygrometer facing outward toward the narrow wall of the box.
5. Pour loose silica desiccant evenly across the bottom of the cereal box and lower the assembled
   floor onto it.

## Measure and tune

All dimensions are millimetres. Keep `floor_thickness`, `hygro_mount_depth`, `dovetail_neck_w`, and
`dovetail_clearance` identical in both `cereal_box_elevated_floor.scad` and
`cereal_box_hygrometer_mount.scad` so the joint mates cleanly. Each `.scad` file remains standalone
without `include` or `use`.

| Input                | Where to measure                                                | Caliper |
| -------------------- | --------------------------------------------------------------- | ------- |
| `box_length`         | Inside end-to-end length above the bottom corner fillet         | 12 in   |
| `box_front_width`    | Inside width near the wide end above the bottom corner fillet   | 6 in    |
| `box_rear_width`     | Inside width near the narrow end above the bottom corner fillet | 6 in    |
| `hygro_body_width`   | Rectangular rear body width behind the hygrometer bezel         | 6 in    |
| `hygro_body_height`  | Rectangular rear body height behind the hygrometer bezel        | 6 in    |
| `hygro_bezel_width`  | Outer front bezel width across the hygrometer face              | 6 in    |
| `hygro_bezel_height` | Outer front bezel height across the hygrometer face             | 6 in    |

`front_corner_r` and `rear_corner_r` approximate the rounded corners inside the cereal box.
`wall_clearance` shrinks the floor contour per side to slip in easily, and `bed_chamfer` adds a 45°
chamfer along the spool-bearing perimeter on the build plate.

For leg sizing and shock absorption, `floor_thickness` and `leg_height` set the lift above the TPU
foot pad, while `leg_wall` and `leg_gusset` control leg strength and the 45° root flare into the
floor. `leg_edge_inset` keeps the outer edge of each TPU foot inside the cereal box's bottom corner
fillet, and `leg_pair_offset` spaces the front and rear leg pairs away from the center pair.
`rib_width` and `rib_height` size the underside beams connecting all six legs; `socket_lead_in` adds
a 45° entry chamfer to guide soft TPU posts into the bores.

`slot_width` should stay smaller than your smallest desiccant beads. `slot_bar` sets the solid web
between slots, `slot_center_spine` splits each slot with a central stiffening spine (set to `0` for
full-width slots), and `slot_rib_margin` plus `slot_edge_margin` hold ventilation slots clear of the
ribs and outer perimeter.

On the hygrometer mount, `hygro_clearance` adds total room around the snap-in body, `frame_wall` and
`bottom_margin` set the solid border and height above the floor, `frame_corner_r` rounds the upper
outer corners, and `clip_lip_depth` plus `clip_relief` form a 45° internal ramp that the
hygrometer's side clips latch behind (set `clip_relief` to `0` for straight through-walls).
`dovetail_clearance` sets the perpendicular gap on each 45° flank, `dovetail_tip_clearance` keeps
the tenon tip slightly inside the underside of the floor, and `mount_front_setback` shifts the mount
forward from the narrow rear nose so the frame clears the curved end wall.

## Printing

Print both parts as modeled, with zero supports:

- **Elevated floor:** upside down with the spool-bearing top face on the build plate and the hollow
  legs, 45° root gussets, and stiffening ribs pointing upward. The only downward-facing overhang is
  the 45° outer bed chamfer around the first layers. Use generous perimeters (three or more) so the
  hollow legs and stiffening ribs print solid. Impact-resistant filaments such as G-Flex, PETG, or
  tough PLA handle dropped spools better than brittle standard PLA.
- **Hygrometer mount:** front face down on the build plate with the dovetail tenon running flat on
  the plate. Every wall is vertical or slopes upward at 45° away from the plate, so nothing
  overhangs.

Test the sliding dovetail fit before filling a full set of boxes, and check that the echoed
`Dovetail joint:` line matches between both renders after any edit. Neither part has been
test-printed yet.

Rebuild both STLs and previews after changing parameters:

```fish
scadformat cereal_box_elevated_floor/cereal_box_elevated_floor.scad
scadformat cereal_box_elevated_floor/cereal_box_hygrometer_mount.scad
.venv/bin/python scripts/build.py \
  cereal_box_elevated_floor/cereal_box_elevated_floor.scad \
  cereal_box_elevated_floor/cereal_box_hygrometer_mount.scad
```
