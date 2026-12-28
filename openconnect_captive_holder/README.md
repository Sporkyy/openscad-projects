<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# openConnect captive holder

[![openConnect captive holder body preview](openconnect_captive_holder.png)](openconnect_captive_holder.stl)
[![openConnect captive holder lid preview](openconnect_captive_holder_lid.png)](openconnect_captive_holder_lid.stl)

| Part        | STL                                       | OpenSCAD                                      |
| ----------- | ----------------------------------------- | --------------------------------------------- |
| Holder body | [STL](openconnect_captive_holder.stl)     | [Source](openconnect_captive_holder.scad)     |
| Top lid     | [STL](openconnect_captive_holder_lid.stl) | [Source](openconnect_captive_holder_lid.scad) |

A two-part closed-top holder that hangs a frequently touched device on an openGrid board with
[openConnect](https://www.printables.com/model/1559478) slots in its back. Unlike an open-topped
box, a screwed-on top lid locks the device in place so pressing buttons or bumping cables cannot
dislodge it; a single open face keeps the button reachable, and a cable slot exits opposite the lid.

Two blind bores in the back wings accept brass heat-set inserts clear of the openConnect slots at
every height. On narrow devices that flare for two side-by-side connectors, both bosses tuck cleanly
inside the existing flared wings with no extra bulk; on wider devices without a flare, the outer
`hull()` forms tangential ears around the bosses automatically. The matching lid drops a shallow
registration plug into the pocket opening and uses flush 90° flat-head countersunk screws.

## Assembly

1. Press one heat-set insert straight down into each upward-opening wing bore with a soldering iron
   tip, stopping flush with (or just below) the top face.
2. Drop the device into the pocket while guiding its attached cable through the bottom-front slot.
3. Seat the lid's underside plug into the top of the pocket, aligning the countersunk screw holes
   with the inserts.
4. Fasten with two flat-head countersunk machine screws in the overall length range echoed by the
   lid render (typically M3 × 8 mm or M3 × 10 mm for standard M3 inserts).

## Measure and tune

All dimensions are millimetres. Keep the shared `Dimensions`, `Tuning`, and `Hardware` values
identical in both `openconnect_captive_holder.scad` and `openconnect_captive_holder_lid.scad` so the
outer profile, registration plug, and screw holes stay aligned. Each file stays self-contained
without `include` or `use`.

| Input           | Where to measure                                                   | Caliper |
| --------------- | ------------------------------------------------------------------ | ------- |
| `item_width`    | Side to side                                                       | 6 in    |
| `item_depth`    | Front to back, over rubber feet or anything else proud of the back | 6 in    |
| `item_height`   | Bottom to top                                                      | 6 in    |
| `insert_od`     | Outside diameter across the knurled ribs of the heat-set insert    | 6 in    |
| `insert_length` | Overall length of the heat-set insert                              | 6 in    |
| `screw_d`       | Major thread diameter of the fastener                              | 6 in    |
| `screw_head_d`  | Wide top diameter across the flat-head countersunk screw           | 6 in    |

Measure your actual heat-set inserts before printing, since nominally identical inserts vary by
brand (`insert_od` and `insert_length`). `insert_interference` is subtracted from `insert_od` to
size the press-in bore; tighten or relax it if inserts sit too loose or push excess melt into the
bore. `insert_wall_min` sets minimum solid plastic around the insert bore, `bore_lead_in` adds a 45°
starting funnel at the top of the bore, and `screw_relief_depth` adds extra depth below the insert
for longer screws and displaced plastic.

`width_clearance`, `depth_clearance`, and `height_clearance` add total room to the pocket (under the
lid plug). `front_opening` cuts the open face with square top corners so the lid seals flush across
the front rim, leaving `front_side_lip` at each side and `front_lip_height` above the floor.
`cord_slot` cuts a vertical U-shaped cable pass-through from the floor center (`cord_slot_back_lip`
ahead of the pocket's back wall) forward through the front wall, with `cord_slot_radius` rounding
the corners at the top of the lower front lip.

`lid_thickness`, `lid_plug_height`, `lid_plug_clearance`, and `lid_chamfer` shape the top cap and
its registration plug. `countersink_recess` sinks the screw heads slightly below the exposed lid
face, and assertions ensure enough solid barrel remains below each countersink.

`flare_for_two_connectors` widens the back for two side-by-side openConnect slots on narrow devices.
`lock_every_slot` places lock nubs on every slot instead of only the corner slots.
`slot_side_clearance` and `slot_depth_clearance` match mitufy's openConnect fit; raise them if slots
print tight.

## The openConnect slot

The slot profile is not original work. It is rebuilt in plain OpenSCAD from mitufy's openConnect
library, `lib/openconnect_lib.scad` in
[opengrid-projects](https://github.com/mitufy/opengrid-projects), CC BY 4.0, so the body file stays
standalone. Nothing in this directory derives from mitufy's holders (CC BY-SA 4.0) or QuackWorks (CC
BY-NC-SA 4.0). See [OPENGRID.md](../OPENGRID.md#openconnect-slots) for the standard dimensions,
licensing chain, and reference check.

Because the slot stands upright, it carries the same two 45° departures as
[openconnect_item_holder](../openconnect_item_holder/README.md):

- **The seat roof.** The flat ceiling across the top of the flange pocket is replaced by continuing
  the two 45° chamfers to a point, seating the flange 0.04 mm higher and centered on the chamfers.
- **The mouth lead-in.** The flat 0.8 mm ledge at the top of the slot mouth is bevelled back at 45°
  toward the back face without changing the taper that bears the flange.

With both departures turned off (`departures = false`), the slot matches mitufy's reference mesh to
within 0.03 mm³ in 1,010.

## Printing

Print both parts as modelled, without supports:

- **Body:** floor on the build plate, pocket and insert bores opening upward. The worst overhang is
  45° inside the upright openConnect slots.
- **Lid:** exposed top face on the build plate, registration plug pointing upward. The worst
  overhang is 45° on the flat-head countersinks and top-edge bevel.

Both parts sit on wide flat footprints and have not yet been test-printed. Check the echoed
`Boss centres` line in both renders to confirm they match after any edit, test insert press fit on a
scrap hole if unsure of your inserts, and confirm slot fit on real openConnect connectors.

Rebuild both STLs and previews after changing parameters:

```sh
scadformat openconnect_captive_holder/openconnect_captive_holder.scad
scadformat openconnect_captive_holder/openconnect_captive_holder_lid.scad
.venv/bin/python scripts/build.py \
  openconnect_captive_holder/openconnect_captive_holder.scad \
  openconnect_captive_holder/openconnect_captive_holder_lid.scad
```
