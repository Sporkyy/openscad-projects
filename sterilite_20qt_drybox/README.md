<!--
SPDX-FileCopyrightText: 2026 Todd Sayre
SPDX-License-Identifier: CC-BY-4.0
-->

# Sterilite 20 qt drybox

**Status:** Planning only. No OpenSCAD sources exist yet; bin dimensions still need to be measured
before buying pipe or other hardware from Lowe's or Home Depot.

A redesign of the internal rack, desiccant system, and hygrometer placement for 20 qt Sterilite
Gasket Boxes storing filament spools. Each bin holds 4 standard 1 kg spools, with room left for an
occasional 5th narrower spool (such as less-than-1 kg support filament). The bins sit broadside-out
on hallway shelves with about 7 mm of overhead clearance and under the workbench, so nothing may
protrude from the outside top of the lid or interfere with stacking. Every desiccant option below
encloses beads completely on the workbench before the cartridge goes near the bin.

## Why the existing rack breaks

The Cookiedeluxe `drybox_endpiece_thin.stl` rack (`205 x 98 x 87 mm`) raises two narrow rails high
off the floor so a `41 mm` tall desiccant tray fits underneath the spools. Putting the rails roughly
`172 mm` apart center-to-center creates a steep wedge against a `200 mm` OD spool: the spool rims
hit at roughly 50° from vertical, turning every 1 kg downward drop into roughly 1.2× outward
horizontal force trying to pry the rails apart. That outward load snaps tall cantilevered towers and
splits vertically printed connecting rods along their layer lines, while thin unsupported 1/2 in PVC
creeps into a bow over time under 4 to 5 kg of spools.

Two changes fix the root cause:

1. **Carry drop shock straight into the bin floor** along a continuous wall or short vertical
   compression path instead of hanging spools on tall printed stilts.
2. **Replace thin 1/2 in PVC** with large-diameter Schedule 40 PVC supported along its full length,
   or with stiffer surplus nominal 1-inch wooden dowels on low rails.

The corner-pipe concept is inspired by a
[functionalprint post by JamesonG42](https://old.reddit.com/r/functionalprint/comments/jpjebd/got_tired_of_filament_rolls_shifting_around_in_my/),
which nests two large PVC pipes directly in the lower corners of a 20 qt gasket box with minimal
printed end brackets.

## Rail and shock-absorber options

### Option A (leading candidate): corner Schedule 40 PVC pipes

Two large-diameter PVC pipes rest directly on the bin floor, tucked tight into both lower corner
walls along their full length. Dropping a full 1 kg spool sends downward shock through rigid PVC
straight into the floor and drives the outward wedge force into the stiffest corner of the box.
Stiffness jumps by roughly 20× to 50× compared to 1/2 in PVC, and because the floor supports the
pipe continuously, sagging disappears.

Four printed end shoes with open through-bores simply keep the pipes from rolling and carry almost
no drop load. Printing the shoes in TPU or G-Flex cushions the ends and avoids brittle cracking; an
optional thin snap-in floor spacer strip keeps both pipes parked in the corners when a bin is empty.

Working estimates below assume a nominal `212 mm` floor width, `245 mm` floor-to-lid height, `2 mm`
shoe wall, `1 mm` floor pad, and a `200 mm` OD spool (recheck against real bin measurements before
buying stock):

| Pipe size         | OD / ID            | Spool top | Nominal lid gap | Silica vol. (2 × `300 mm`) | Gap between pipes |
| ----------------- | ------------------ | --------- | --------------- | -------------------------- | ----------------- |
| `1.5-inch` Sch 40 | `48.3` / `40.9 mm` | `~220 mm` | `~25 mm`        | `~790 mL`                  | `~111 mm`         |
| `2-inch` Sch 40   | `60.3` / `52.5 mm` | `~238 mm` | `~7 mm`         | `~1,300 mL`                | `~87 mm`          |

- **`1.5-inch` Sch 40 PVC** leaves comfortable crown clearance under the molded lid stiffening ribs
  and for slightly oversized `202` to `205 mm` spools, while still holding nearly `800 mL` of silica
  across both pipes (if using inside-pipe cartridges).
- **`2-inch` Sch 40 PVC** maximizes silica volume and lowers the contact angle further, but leaves
  little room under the lid until real inside height and rib drop are measured.

### Option B (no-store alternative): low-rail 1-inch wooden dowels

If skipping the PVC run, reuse surplus nominal 1-inch (`~25.4 mm`) wooden dowels (the same stock
planned for [`ams_lite_heater_shelves`](../ams_lite_heater_shelves/README.md)) and drop them low on
short TPU shock-mount blocks:

- Tall, slender TPU "eye bolts" sitting above a shallow floor socket would fold sideways under the
  50° wedge force of wide rails. Moving desiccant off the centerline narrows dowel spacing to about
  `136 mm`, cutting the contact angle to roughly 37° (over a third less outward prying force) and
  dropping dowel centers to about `26 mm` off the floor (`~16 mm` spool bottom, `~29 mm` nominal lid
  headroom).
- Each squat TPU block (with an optional oval squish slot beneath the dowel, similar in spirit to
  [`foot_with_post`](../foot_with_post/README.md)) drops through an **open-bottom square socket** in
  a flat rigid floor tie-bar so the TPU compresses straight onto the Sterilite floor while the rigid
  tie-bar handles outward spreading force in tension.
- Printing the TPU blocks on their side wraps continuous perimeters around the dowel. A deep
  C-cradle lets dowels pop straight up out of the blocks; a closed eye locks the frame together for
  lifting the rack out as one piece.

## Desiccant cartridge options

Every option below fills over a funnel and closes completely on the workbench before going into the
bin, eliminating open-tray spills.

### Option 1 (pairs with Option A): perforated corner PVC with cylindrical cartridges

The spool rim meets the PVC pipe around 10:30, the floor at 6:00, and the bin wall at 3:00. The
inward-facing lower flank (`~8:00` to `9:00`) carries no drop load, so drilling a row of large `19`
to `25 mm` holes along that unloaded side with a spade bit or hole saw lets air circulate freely
without weakening the pipe.

Print standalone perforated cylinders (`~140 mm` long, two per pipe so they print vertically with no
supports) with bead-trapping slots (`~2 mm` wide) and threaded or twist-lock end caps. Fill and cap
each cartridge on the workbench, then slide two cartridges straight into each pipe through the
open-bored end shoes.

- **Pros:** Largest desiccant capacity (`~790` to `1,300 mL`, roughly 6 to 12+ months between
  recharges in a gasketed bin), zero adhesives, nothing on the lid, and full length left open for a
  5th narrow spool.
- **Trade-off:** Recharging means lifting the spools out to slide or tilt the pipes out of the bin.

### Option 2: underside-of-lid upper-corner pods on rib-keyed shear cradles

Photos of the Sterilite 20 qt lid underside show a continuous molded perimeter stiffening rib wall,
outer recessed channels, and a recessed flat center vault. Nothing may attach to the outside top of
the lid, so any lid hardware lives strictly inside the bin. Because the walls flare outward toward
the top and low dowels keep spools roughly `25` to `29 mm` below the lid, the two upper corners
mirroring the rails have generous beveled dead space; attaching pods to the **lid** lifts them clear
of the `200 mm` spool sweep automatically every time the lid opens.

- Smooth polypropylene (PP) has molded release draft on its ribs, so pure friction clips or spreader
  bars tend to creep downward under silica weight.
- Instead, design wide-flange cradles that **straddle and key against the molded stiffening ribs**
  (and their step notches) so the ribs absorb all push/pull force, paired with IPA-cleaned, lightly
  scuffed PP tape or adhesive circles holding only static weight.
- Join each sealed sliding-lid pod to its cradle with a **horizontal 45° dovetail** so removing a
  pod loads the tape in shear rather than peel. Split each side into two shorter, lighter pods
  (`~130` to `140 mm` long) to keep weight per cradle low.

### Option 3: pull-out end-wall vertical cassette

Standard 1 kg spools leave roughly `70 mm` of unused length at one end of the bin. A tall, sealed
perforated cassette with a top finger handle slides straight down into that bay and lifts out for
recharging without touching a single spool or using any adhesives.

- **Pros:** Fastest recharge access, large volume, and zero lid or pipe modification.
- **Trade-off:** Must be pulled out (or swapped for a slim `~25 mm` version) in any bin carrying a
  5th narrow support spool.

### Option 4: gravity-held floor tray or low side wedges

- **Standalone sealed floor tray** between corner PVC pipes (`~87` to `111 mm` clear gap): keeps
  drilling optional while fixing Cookiedeluxe's open-tray problem with a sliding dovetail lid that
  seals on the workbench.
- **Floor side wedges** beside Option B's low 1-inch dowels: slim sealed pods tucked outside the
  spool arc along both long walls, leaving 5th-spool length free at smaller silica volume (`~17 mm`
  thick).

## Front-wall hygrometer mount

Because bins sit broadside-out on the hallway shelves and under the workbench, mount the same
standard rectangular mini hygrometer used in
[`cereal_box_elevated_floor`](../cereal_box_elevated_floor/README.md) (`48 x 28.6 mm` bezel,
`45.2 x 26.2 mm` body) right behind the translucent outward-facing long wall:

- **With Option A corner PVC:** A C-clip saddle snaps onto the upper-outer shoulder of the front
  pipe, positioning the hygrometer around `z = 49` to `79 mm` (`1.5-inch` PVC) or `z = 61` to
  `91 mm` (`2-inch` PVC) tilted at the wall's `~4°` draft, `1` to `2 mm` off the plastic with `20+`
  mm of clearance ahead of the spool arc.
- **With Option B 1-inch dowels:** A sliding dowel-rider C-clip snaps onto the front dowel and tilts
  the bezel against the lower front wall (`z ≈ 22` to `52 mm`), completely clear of the spools.

## Lowe's and Home Depot shopping notes

Measure at least one real 20 qt bin before buying anything so pipe diameter and stick count are
confirmed.

- **Schedule 40 PVC pipe:** `1.5-inch` (preferred starting candidate) or `2-inch`, depending on
  measured lid headroom. Two `~340 mm` (`~13.5 in`) rails per bin consume about `2.25 ft` per bin,
  so one `10 ft` stick covers 4 bins.
- **Drilling tools (Option 1 only):** `3/4 in` or `1 in` spade bit or hole saw, plus a deburring
  tool or sandpaper to knock off sharp interior burrs before sliding printed cartridges in.
- **Option B alternative:** Skip PVC if building from surplus nominal 1-inch wooden dowels already
  on hand.

## Measurements needed before modeling

| Measure                          | Where to take it                                                            | Tool           |
| -------------------------------- | --------------------------------------------------------------------------- | -------------- |
| Inside floor width and length    | Flat bottom inside the corner fillets                                       | Tape / `12 in` |
| Inside top width and length      | Just below the rim under the blue gasket (gives exact wall draft angle)     | Tape / `12 in` |
| Inside height to center vault    | Flat bin floor up to the flat center ceiling of the closed lid              | Tape measure   |
| Lid rib drop and thickness       | Ceiling down to rib bottom tip; thickness at rib tip (and draft if visible) | `6 in` caliper |
| Lid rib inside-to-inside spans   | Between the two long ribs, between end ribs, and straight notch span        | Tape measure   |
| Outer lid channel width          | Long rib outer face to inner edge of the gasket rim                         | `6 in` caliper |
| Bottom corner fillet radius      | Approximate radius where floor meets long wall (for shoe contour)           | Radius gauge   |
| Actual pipe or dowel OD and ID   | Two rotations (Sch 40 PVC or 1-inch wood dowel)                             | `6 in` caliper |
| Standard and narrow spool widths | Rim-to-rim width of typical 1 kg spool and narrower support filament spool  | `6 in` caliper |
| Hygrometer body and bezel        | Confirm match with `cereal_box_hygrometer_mount` or record new sizes        | `6 in` caliper |

## Open decisions

- [ ] Confirm **Option A** (corner Sch 40 PVC) vs **Option B** (surplus 1-inch dowels + squat TPU
      shock blocks).
- [ ] If Option A, lock **`1.5-inch`** vs **`2-inch`** Sch 40 PVC after measuring floor-to-lid and
      rib-tip headroom.
- [ ] Pick desiccant cartridge placement: **Option 1** (inside-pipe cylindrical cartridges),
      **Option 2** (rib-keyed lid shear pods), **Option 3** (pull-out end cassette), or **Option 4**
      (sealed floor tray / side wedges).
- [ ] Decide whether to print end shoes in TPU or G-Flex, and whether to add an optional snap-in
      floor spacer bar between the corner pipes.

## Staged verification plan

- [ ] Measure one 20 qt Sterilite bin and lid completely and record the values above.
- [ ] Print one test corner shoe (or squat TPU shock block) and check fit against the real pipe or
      dowel, floor fillet, and bin corner before printing a full set.
- [ ] Print a short test ring for the cartridge screw cap or dovetail rail to tune clearance.
- [ ] Drill one PVC pipe (if choosing Option 1), load with capped cartridges, and confirm smooth
      insertion and zero burrs catching the cartridges.
- [ ] Verify the hygrometer sits cleanly against the long wall without rubbing when spools slide
      end-to-end, then drop-test a full 1 kg spool onto the loaded rails.
