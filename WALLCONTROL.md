<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Wall Control notes

Reference for building Wall Control slotted steel pegboard mounts in this repository. It collects
physical 20-gauge steel panel dimensions, our clean-room two-row vertical hook profile, print
orientation rules for strength, and the licensing boundary across the Wall Control ecosystem.

This file is about the **system**, not about any one part, so it stays at the top level rather than
in a part's directory. Parts link back to it.

## The panel grid

Wall Control metal pegboard panels combine traditional round pegboard holes with elongated vertical
slots pressed into 20-gauge steel:

| Feature                 | Nominal (imperial) | Metric / painted note                              |
| ----------------------- | ------------------ | -------------------------------------------------- |
| Panel material          | 20-gauge steel     | ~0.91 mm bare; ~1.1 to 1.3 mm with powder coat     |
| Perimeter wall standoff | 3/4 in             | 19.05 mm built-in return flange behind panel face  |
| Horizontal slot pitch   | 1.00 in            | 25.4 mm center to center between vertical columns  |
| Vertical slot pitch     | 2.00 in            | 50.8 mm center to center; interleaved with rounds  |
| Round peg hole diameter | 1/4 in             | 6.35 mm on a 1.00 in x 1.00 in grid                |
| Vertical slot height    | ~1.00 in           | 25.4 mm nominal; ~23.5 to 25.4 mm on painted steel |
| Vertical slot width     | ~3/32 in           | ~2.4 mm nominal; powder coat narrows the opening   |

Because slots and round holes alternate down every vertical column, the mounting holes repeat every
inch (`25.4 mm`), while the vertical slots themselves repeat every two inches (`50.8 mm`) with a
solid inch of steel separating adjacent slot openings.

## Clean-room two-row vertical hook profile

All Wall Control parts in this repository use an original clean-room hook profile derived directly
from the physical sheet-metal dimensions above. A bracket engages two vertically stacked slots in
one column (`50.8 mm` pitch), with `x = 0` as the panel-bearing backplate face and `y = 0` at the
bottom edge of the lower slot:

| Parameter            | Value / expression | Purpose                                                        |
| -------------------- | ------------------ | -------------------------------------------------------------- |
| `hook_thickness`     | 2.1 mm             | Blade width entering the vertical slot; tune for powder coat   |
| `panel_gap`          | 1.5 mm             | Sheet-metal pocket depth behind backplate on lower catches     |
| `upper_gap`          | `panel_gap + 0.3`  | Extra clearance on upper locking ear during tilt-in            |
| `upper_throat_extra` | 0.8 mm             | Sloped entry throat above neck clearing tight painted slots    |
| `hook_depth`         | 8.5 mm             | Rear reach behind panel face, clear of the 19.05 mm standoff   |
| `hook_drop`          | 3.0 mm             | Locking catch drop below the bottom edge of each slot          |
| `hook_neck_h`        | 20.0 mm            | Neck height in slot (23.0 mm total pass-through with drop)     |
| `upper_ear_h`        | 6.5 mm             | Locking overlap behind the steel above the top slot            |
| `backplate_bottom_y` | -2.0 mm            | Lower bearing extension below the lower slot bottom            |
| `backplate_top_y`    | 74.2 mm            | `50.8 + 25.4 - 2.0` mm spine top matching upper slot clearance |

The lower hook has a flat top edge for straight entry; the upper hook carries the locking ear and
sloped clearance throat. To mount a bracket, tilt the bottom away from the board so the upper ear
enters the top slot, lift until the lower catch clears its slot bottom, swing the bracket flat
against the steel, and drop it straight down `3.0 mm` until both catches seat.

Kinematic collision checks across `23.5 mm` to `25.4 mm` slot heights and `1.2 mm` to `1.4 mm`
painted steel thicknesses confirm a continuous tilt-in, swing-in, and drop-down path with no
interference. Slot fit has also been verified on a physical Wall Control board with a printed test
bracket. Always verify your first test print on your own painted or galvanized panel and adjust
`hook_thickness` or `panel_gap` in small steps if the blade binds or rocks.

## Printing and strength rules

1. **Print hooks flat in the `XY` plane along one vertical column.** Stacking the two hooks
   `50.8 mm` apart vertically lets every continuous perimeter loop run straight from both hooks into
   the bracket spine and load-bearing arm, with zero supports and no perpendicular layer-line seam.
2. **Avoid horizontal dual-slot towers.** Putting two hooks side by side (`25.4 mm` apart in `Z`) on
   a flat-printed arm creates an un-braced cross-layer `T`-joint with less than half the vertical
   moment arm and forces supports between the floating hooks.
3. **Keep hook blades flush on the build plate (`z = 0`).** Putting the `hook_thickness` blades on
   `z = 0` avoids bridges and keeps the backplate bearing face (`x = 0`) flat and square against the
   steel. Do not chamfer the `x = 0` wall-contact face into the panel pocket.
4. **Watch the first-layer blade width.** Elephant's foot on the first layer widens the hook blade
   right where it enters the slot; if a painted slot feels tight, trim the bottom edge slightly or
   lower `hook_thickness` by `0.1 mm`.

## Licensing boundary

Wall Control's slotted metal pegboard is a physical mechanical interface, not a Creative Commons
source work. However, **third-party printable Wall Control ecosystems are mixed-licence**:

- **DDD Printable Wall Control System** by `luma` / Alen Derusha (`aderusha`) and derivatives such
  as `poprhythm`'s **Wall Control Plier Holder** are **CC BY-NC-SA 4.0**. NonCommercial and
  ShareAlike conflict with this repository's CC BY 4.0 policy for printable objects, so nothing in
  this repository derives from DDD or any NC-SA model.
- `nm3d`'s **Wall Control Tape Holder** is CC BY 4.0; this repository's tape holder is a fresh
  clean-room parametric redesign built around the vertical two-row hook profile above rather than an
  import or mesh edit of either upstream file.

Check the licence header or page of any third-party Wall Control model before referencing or
adapting it.

## Things that looked true and were not

- **"Wall Control slots are on 1-inch vertical centers."** The grid of holes and slots alternates on
  `1 in` rows, which makes that summary sound right; vertical slots themselves sit `2 in`
  (`50.8 mm`) apart center to center vertically, with a solid inch of metal between slots.
- **"Two horizontal side-by-side hooks are stronger than one."** Side-by-side hooks double lateral
  width without increasing vertical leverage, so cantilevered loads still pry against a single
  ~`21 mm` slot height instead of the `~73 mm` vertical span of a two-row mount.
- **"All 3D-printed Wall Control hooks share one permissive licence."** DDD is widely used and
  appears everywhere on Printables and GitHub, yet it carries CC BY-NC-SA 4.0 rather than CC BY 4.0.
