<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# openConnect curved holder

[![openConnect curved holder preview](openconnect_curved_holder.png)](openconnect_curved_holder.stl)

[STL](openconnect_curved_holder.stl) · [OpenSCAD source](openconnect_curved_holder.scad) ·
[Parameter sets](openconnect_curved_holder.json)

An open-topped cradle that hangs a rounded-corner device on an openGrid board by
[openConnect](https://www.printables.com/model/1559478) slots embedded flush in its back. The inside
pocket conforms to the device's lower corner arcs so the device sits snugly without dead corner
space; the outside wraps concentrically down to 45° from vertical, then runs straight at 45° to a
flat base on the build plate. Because concave inside arcs face upward, the entire holder prints
upright in one piece without supports.

A conformal curved front opening frames the front face while leaving slim retention lips along the
sides and lower curves, and a bottom-front pass-through lets plugged-in cables drop straight out
underneath. Optional 45°-peaked side windows leave vents and microphones unobstructed.

## Hanging it

Fit openConnect connectors to the board where the holder is to go. Hold the holder a little high so
the lower ends of its slots sit over the connectors, then push it flat against the board and slide
it down. The connectors run up their tracks into the seats at the top, and the outer corner slots
click as their lock nubs pass. Lift it straight up to take it off.

Every slot carries load whether or not it has a lock. The back wall filters a horizontally centred,
top-justified 28 mm slot grid against the curved lower corners and bed bevel (anchoring the top row
as high as `wall_thickness` allows above its internal seat roofs), keeping solid margin around every
active slot, and the render echoes how many slots fit.

## Measure and tune

All dimensions are millimetres. The four inputs are outside dimensions of the device:

| Input           | Where to measure                                                      | Caliper |
| --------------- | --------------------------------------------------------------------- | ------- |
| `item_width`    | Side to side across the flat edges                                    | 6 in    |
| `item_depth`    | Front to back, over rubber feet or anything else proud of the back    | 6 in    |
| `item_height`   | Bottom to top across the flat edges                                   | 6 in    |
| `item_diagonal` | Outside jaws across opposite rounded corners, rocked for the max span | 6 in    |

To measure `item_diagonal`, open the outside jaws wider than the device, place one jaw on each
opposite rounded corner, and rock gently so the reading settles on the widest corner-to-corner span.
The source derives the corner radius from `item_width`, `item_height`, and `item_diagonal`, then
echoes it in the console so you can verify it against the physical device. Close the jaws gently on
rubber feet, since they squash and a firm reading comes out short.

`width_clearance` and `depth_clearance` are added to the measured width and depth as totals (not per
side). Zero is a press fit because a pocket prints slightly under size; add extra depth clearance
for rubber feet that grip the back wall as the device slides in.

`rim_drop` lowers the walls below the top of the device so its upper corners stay easy to grab when
lifting it out. Zero puts the rim level with the top of the device.

`front_opening` cuts the conformal curved window through the front wall, leaving `front_lip` along
the sides and around the lower corner arcs. `front_rim_radius` rounds the two upper corners where
the opening meets the rim.

`bottom_opening` opens the floor `bottom_opening_width` wide and `bottom_lip` clear of the back and
front walls, letting wide port clusters drop straight through underneath while keeping both bottom
rails unbroken across the lower curves and flat on the build plate. `cord_slot` cuts a forward
channel (`cord_slot_width`, `cord_slot_offset`, and corner radius `cord_slot_radius`) out through
the front wall so cables can be threaded in one at a time:

- When `cord_slot_width` covers or exceeds `bottom_opening_width`, the holder cuts a single wide
  U-shaped slot open from the front straight back to `bottom_lip`, so multiple plugged-in cables
  drop out together and the device lifts out without unplugging.
- When `cord_slot_width` is narrower (or `cord_slot` is off), the holder keeps the rounded
  rectangular floor opening sized by `bottom_opening_width` and `bottom_lip`, with both the back and
  front rails intact across the flat feet, and runs any narrower `cord_slot` forward through the
  front wall.

Where the cord slot meets the curved front opening, an analytical tangent fillet blends the vertical
slot edge smoothly into the flat lip or lower arc. Because `bottom_opening_width` is decoupled from
`cord_slot_width`, a wide port cluster (such as Power, Ethernet, and HDMI) can clear the floor
opening without cutting into the narrow flat base between the 45° lower outer bevels.

`side_opening` cuts a 45°-peaked gable window through both side walls, leaving `side_window_margin`
around the opening and rounding the bottom corners with `side_window_radius`. Because the roof rises
at 45° by construction, the window prints without supports regardless of depth.

`wall_thickness` sets the side walls, front wall, and the wall behind the 2.7 mm openConnect slots;
`floor_thickness` sets the bottom under the flat pocket floor and corner curves. `corner_radius`
rounds the four vertical outside edges, and `bed_chamfer` cuts a 45° bevel along the front and back
edges resting on the build plate. `lock_every_slot` places lock nubs in every active slot instead of
only the outer corner slots. `slot_side_clearance` and `slot_depth_clearance` match mitufy's
openConnect slot fit; raise them slightly if slots print tight on your printer.

Assertions guard against invalid diagonals, corner radii too large for the body, overly thin walls,
`bottom_opening_width` cutting too close to the side walls, `cord_slot` cuts reaching too close to
the outer bed feet, fillets colliding with `bed_chamfer` or the front floor ledge, and back walls
with no room for a slot.

## Devices

The values in the source are whatever was printed last. Named device configurations live in
[`openconnect_curved_holder.json`](openconnect_curved_holder.json):

- **Apple TV (2026)** ([STL](openconnect_curved_holder_apple_tv_2026.stl),
  [preview](openconnect_curved_holder_apple_tv_2026.png)). Uses measured dimensions
  `item_width = 93.2`, `item_depth = 30.8`, `item_height = 93.2`, `item_diagonal = 114.7`,
  `rim_drop = 20`, `bottom_opening_width = 82`, `cord_slot_width = 20`, `front_lip = 4`, and
  `bottom_lip = 6`. The wide floor opening clears Power, Ethernet, and HDMI without cutting through
  the front bed feet, while the narrower front slot lets each cable thread in.

In the OpenSCAD app, open `openconnect_curved_holder.scad` and choose a set from the Customizer
dropdown. From the command line:

```sh
/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD -o appletv.stl \
  -p openconnect_curved_holder/openconnect_curved_holder.json -P "Apple TV (2026)" \
  openconnect_curved_holder/openconnect_curved_holder.scad
```

A misspelled `-P` name silently renders the source's own values, so check the echoed console lines
before printing. See [docs/design-conventions.md](../docs/design-conventions.md#parameter-sets) for
the parameter-set conventions.

## The openConnect slot

The slot profile is not original work. It is rebuilt in plain OpenSCAD from mitufy's openConnect
library, `lib/openconnect_lib.scad` in
[opengrid-projects](https://github.com/mitufy/opengrid-projects), CC BY 4.0, so this file remains
standalone. Nothing in this part derives from mitufy's holders (which are CC BY-SA 4.0) or from
QuackWorks (CC BY-NC-SA 4.0). See [OPENGRID.md](../OPENGRID.md#openconnect-slots) for the standard
dimensions, licensing chain, and reference check.

Because the slot stands upright, it carries the same two 45° departures as
[openconnect_item_holder](../openconnect_item_holder/README.md):

- **The seat roof.** The flat ceiling across the top of the flange pocket is replaced by continuing
  the two 45° chamfers to a point, seating the flange 0.04 mm higher and centered on the chamfers.
- **The mouth lead-in.** The flat 0.8 mm ledge at the top of the slot mouth is bevelled back at 45°
  toward the back face without changing the taper that bears the flange.

With both departures turned off (`departures = false`), the slot matches mitufy's reference mesh to
within 0.03 mm³ in 1,010.

## Printing

Print as modelled: flat feet on the build plate, opening up, no supports. Every overhanging surface
is at or shallower than 45° from vertical (outer lower tangent bevels, front and back bed chamfers,
side-window gables, and the upright openConnect slot chamfers, seat roof, and mouth lead-in); the
concave curved cradle inside faces upward and prints cleanly with no overhang.

The wide flat feet and rear ledge give solid bed adhesion without brims or tree supports, and the
flush back wall eliminates any gap or overhang behind the openConnect plate. This part has not yet
been test-printed, so verify slot fit on real connectors and corner clearance on the device before
committing to a final print.

Rebuild the STL and preview after changing parameters:

```sh
scadformat openconnect_curved_holder/openconnect_curved_holder.scad
.venv/bin/python scripts/build.py openconnect_curved_holder/openconnect_curved_holder.scad
```
