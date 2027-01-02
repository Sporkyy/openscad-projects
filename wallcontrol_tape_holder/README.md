<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Wall Control tape holder

[![Left bracket preview](wallcontrol_tape_holder_left.png)](wallcontrol_tape_holder_left.stl)
[![Right bracket preview](wallcontrol_tape_holder_right.png)](wallcontrol_tape_holder_right.stl)

| Part          | STL                                      | OpenSCAD                                     |
| ------------- | ---------------------------------------- | -------------------------------------------- |
| Left bracket  | [STL](wallcontrol_tape_holder_left.stl)  | [Source](wallcontrol_tape_holder_left.scad)  |
| Right bracket | [STL](wallcontrol_tape_holder_right.stl) | [Source](wallcontrol_tape_holder_right.scad) |

A mirrored pair of monolithic brackets for holding tape rolls on wooden dowels mounted to a Wall
Control slotted metal pegboard. Each bracket engages two vertically stacked slots in a single column
so the entire load path (hooks, spine, braced lower truss, and curved dowel cradle) prints flat on
the build plate with continuous XY perimeters and no supports; this removes the fragile cross-layer
T-joint found on horizontal dual-slot tape holders and increases vertical leverage against sagging
rolls.

With `captured_ends` enabled, blind sockets replace through-holes so the two brackets cap both ends
of every dowel together with no separate end caps to glue on. The hook profile is clean-room CC BY
4.0 geometry built from physical 20-gauge steel panel dimensions; see
[WALLCONTROL.md](../WALLCONTROL.md) for the panel grid, hook geometry, and licensing boundary.

## Measure and tune

| Input            | Where to measure                                                      | Caliper |
| ---------------- | --------------------------------------------------------------------- | ------- |
| `dowel_d`        | Outside jaws across the wooden dowel at its widest spot               | 6 in    |
| `cradle_inner_d` | Clear inside diameter required for the tape rolls sitting on the rack | 6 in    |

Wooden dowels are rarely round and rarely match the nominal size on the label. Measure each dowel in
several spots and at two or three rotations, and enter the largest reading. Keep both `.scad` files
in sync when changing shared dimensions or tuning knobs, since each file stays self-contained.

### Standard imperial dowel sizing and stiffness

Bending stiffness of a round dowel scales with the fourth power of its diameter ($d^4$). Using
`5/16 in` dowels as the baseline, stepping up to `3/8 in` already more than doubles stiffness, and
`1/2 in` increases it more than sixfold:

| Nominal (imperial) | Exact metric | Relative stiffness vs `5/16 in` |
| ------------------ | ------------ | ------------------------------- |
| `5/16 in`          | `7.94 mm`    | `1.0x`                          |
| `3/8 in`           | `9.53 mm`    | `2.1x`                          |
| `1/2 in`           | `12.70 mm`   | `6.6x`                          |
| `5/8 in`           | `15.88 mm`   | `16.0x`                         |
| `3/4 in`           | `19.05 mm`   | `33.2x`                         |

Treat the metric column as a starting estimate when ordering dowels; always re-measure the actual
stock with calipers before slicing, since hardwood dowels commonly vary by a few tenths of a
millimetre.

### Cutting imperial dowels for captured ends

On a Wall Control panel, vertical slot columns are spaced on whole-inch centers (`N * 25.4 mm`).
When `captured_ends` is enabled, the bracket hooks lock at each column's slot centerline while the
outer cap wall keeps each dowel end from poking out through the side of the bracket. The maximum
distance between the two blind socket floors is:

```text
max_length = N * 25.4 - 2 * (end_wall - hook_thickness / 2)
```

Each `.scad` echoes the exact deduction for your chosen `end_wall` and `hook_thickness` when you
render it. As a practical imperial shop rule, cut every dowel roughly `1/4 in` (`~6 mm`) shorter
than the whole-inch slot span `N` so the dowels seat comfortably inside both brackets without
bottoming out before the hooks drop down into the panel slots.

| Slot span (`N`) | Span (inches / mm) | Practical rough cut |
| --------------- | ------------------ | ------------------- |
| `8`             | `8 in` / `203 mm`  | `7-3/4 in`          |
| `12`            | `12 in` / `305 mm` | `11-3/4 in`         |
| `16`            | `16 in` / `406 mm` | `15-3/4 in`         |

Leave a little end play rather than cutting to a hard bottoming fit; square cuts keep all dowels
parallel and make the assembled rack easier to hang.

### Tuning knobs

- **Dowel fit and caps:** `captured_ends` switches between blind captured sockets and open
  through-holes (for legacy dowels fitted with separate [`dowel_endcap`](../dowel_endcap/README.md)
  caps). `dowel_clearance` adds bore play for glue or friction fit, `socket_depth` sets dowel
  engagement into each bracket, `end_wall` sets the solid outer cap thickness, and `dowel_wall` sets
  the minimum ring of plastic around each bore.
- **Structure:** `dowel_count` sets how many dowels span the curved arc, `backplate_thickness` sizes
  the vertical spine behind the cradle, `strut_width` sizes the lower horizontal brace, and
  `truss_cutout` toggles the lightening window inside the brace.
- **Wall Control fit:** `hook_thickness` tunes blade fit inside vertical panel slots (lower slightly
  if powder coat or first-layer squish binds), and `panel_gap` tunes the sheet-metal pocket depth
  behind the backplate.
- **Edges and fillets:** `bed_chamfer` breaks the build-plate perimeter at 45°, `top_radius` rounds
  the exposed top edges, `socket_lead_in` cuts a 45° funnel into each socket mouth,
  `shoulder_radius` smooths the upper backplate transition into the cradle arc, and
  `truss_corner_radius` rounds the corners inside the truss cutout.

## Printing and mounting

Print both brackets flat as exported, hooks resting on the build plate and dowel sockets opening
upward, with no supports. The steepest downward-facing surfaces sit at 45° on the bed chamfer. Use
generous perimeters (for example 4 or more walls) and solid infill around the hooks if your slicer
allows modifier meshes; PETG or PLA both work well for indoor tape racks.

To mount the assembled rack:

1. Seat all dowels cleanly into both brackets and verify the pair stands parallel at your target
   whole-inch slot span `N`.
2. Tilt the bottoms away from the Wall Control board so the upper locking ears enter the top row of
   slots.
3. Lift slightly until the lower catches clear the lower slots, swing both brackets flat against the
   steel, and drop straight down until the catches seat.

Wall Control slot fit has been verified on a printed test bracket; dowel retention and loaded sag
remain to be checked on a full assembled pair. Test one bracket against your own panel before
printing a batch if your finish thickness differs.
