<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Monitor lightbar spacer

[![Monitor lightbar spacer preview](monitor_lightbar_spacer.png)](monitor_lightbar_spacer.stl)

[View or download STL](monitor_lightbar_spacer.stl) ·
[OpenSCAD source](monitor_lightbar_spacer.scad)

A vented rear-step filler block that sits strictly behind a thin OLED panel so a clamp-style monitor
light bar has a flat top deck and a continuous vertical rear landing face. Designed for razor-thin
panels with a sloped electronics housing shoulder underneath (such as a 42-inch LG C5 OLED holding a
BenQ ScreenBar Halo 2); nothing extends over the front bezel or contacts the screen glass.

A side-to-side plenum tunnel with 45° ceiling flanks fed by 45°-gabled intake ports along the sloped
underside lets top housing vents breathe out both ends while leaving the front adhesive face, top
deck, and rear counterweight face completely solid.

## Installation

1. Clean the back of the upper OLED panel (and the spacer's flat front face) with isopropyl alcohol
   and let both dry.
2. Apply double-sided adhesive pads or tape strips to the spacer's uninterrupted flat front face.
   Wait to press firmly until the sloped bottom rests flush on the rear housing shoulder with the
   top deck level with the upper rim of the panel.
3. Mount the monitor light bar over the combined panel-and-spacer edge so the front lip hooks the
   panel bezel, the ribbed rubber rest pad sits squarely on the spacer's top deck, and the rear
   counterweight lands against the flat vertical back wall.

## Measure and tune

All dimensions are millimetres, measured on the rear step of the panel above the electronics housing
and across the light bar clamp:

| Input          | Where to measure                                                        | Caliper |
| -------------- | ----------------------------------------------------------------------- | ------- |
| `panel_drop`   | Top edge of the panel down the back to where the sloped shoulder starts | 6 in    |
| `bevel_drop`   | Vertical drop across the sloped rear electronics shoulder               | 6 in    |
| `housing_step` | Flat back of the thin panel straight back to the rear housing face      | 6 in    |
| `spacer_width` | Width across the clamp, plus extra span for side-to-side adjustment     | 6 in    |

Set `bevel_drop` to `0` for a square horizontal electronics step; keep it below `housing_step` so
the sloped shoulder stays within the 45° overhang limit when printed front-face down.
`top_rear_chamfer` breaks the top-rear edge behind the clamp, `shoulder_relief` cuts a 45° corner
clearance notch at the panel-to-housing crease so a molded fillet does not hold the spacer off the
panel back, and `end_chamfer` adds uniform 45° bevels around both left and right end faces.

For airflow over rear housing cooling vents, `vent_plenum` opens the horizontal side-exhaust tunnel
(`false` prints a solid block). `front_wall`, `rear_wall`, and `bottom_wall` preserve solid meat
behind the adhesive face, counterweight landing wall, and sloped base; `plenum_height` sizes the
airway while keeping a thick solid slab under the top deck. `end_foot`, `vent_rib`, and `vent_count`
lay out the 45°-gabled intake openings along the sloped underside.

Assertions guard against steep shoulder slopes, invalid chamfers or reliefs, end chamfers exceeding
wall margins, overly thin top decks, and intake gables reaching into the rear wall.

## Printing

Print **front-face down** as modeled, with zero supports and no brim required:

- The wide flat adhesive face sits straight on the build plate, giving maximum bed adhesion and a
  smooth first-layer bonding surface for adhesive pads or tape strips.
- The sloped shoulder rises at a gentle angle well under 45°; every remaining overhang (the crease
  relief, the side-exhaust plenum ceiling, and the bottom intake port roofs) is constructed at 45°.
- Because the front adhesive face and rear counterweight landing face are top and bottom skins in
  this orientation, leave top and bottom shell layers enabled and rely on the modeled open vents for
  airflow rather than zero-shell exposed infill.
- PLA adheres well to double-sided tape and pads; use PETG if the rear housing above your vents runs
  warm enough to soften PLA. Use three or more perimeters so the outer walls and vent bridges stay
  stiff under clamp pressure.

Rebuild the STL and preview after changing parameters:

```fish
scadformat monitor_lightbar_spacer/monitor_lightbar_spacer.scad
.venv/bin/python scripts/build.py monitor_lightbar_spacer/monitor_lightbar_spacer.scad
```
