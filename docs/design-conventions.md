<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Design conventions

Conventions for measuring parts, structuring OpenSCAD sources, managing Customizer parameter sets,
rounding edges, and keeping exported meshes clean.

## Caliper measurements

Measurements come from calipers, so parameters must be things a caliper can reach: outside
diameters, clear gaps, and edge-to-edge spans. Never ask for a center-to-center distance or any
dimension inside a hollow solid; derive those instead.

Every measured parameter names the caliper that reaches it, in the `Caliper` column of the part
README's measuring table. Capacity is what the tool is sold by and it reads nothing past that: 6 in
is 150 mm, 8 in is 200 mm, and 12 in is 300 mm. State the smallest size that covers the values the
part is sized for, in inches, since that is the size printed on the tool. A value sitting within
about 5 mm of a capacity calls for the next size up, because the jaws run out before the scale does.
This is a sanity check as much as a shopping list: a parameter whose value needs a bigger caliper
than the reader owns was measured some other way, and a measurement taken some other way is how the
wrong dimension gets entered.

Caliper sizes and measuring tips (which jaws, where to take the reading, which of several readings
to keep) live in the part's README, not in the source. The source declares the measured inputs; the
README says how to take them. Repeating that guidance in every `.scad` only gives it a second copy
to drift. A source comment says what a parameter is when its name leaves that unclear, and stops
there.

## Source structure and settings

Sections are `// MARK: Title` comments in Title Case, followed by a blank line, matching the house
style of the sibling userscripts and userstyles repos. In order: `Dimensions`, `Tuning`, any
external standard (such as `openConnect Interface`), `Derived`, `Checks`, then the geometry
sections.

`Dimensions` holds what a user edits most (the measured inputs, plus the few sizing choices changed
on nearly every print) together at the top so editing is fast. `Tuning` follows, its groups ordered
by how often they change.

Settings are terse. Each group gets at most one comment line above it and one parenthesised hint
line below it, such as `// (Zero is a press fit)`; each value gets a trailing unit and, only if its
name leaves it unclear, a few words: `// mm, over the threads`. Reasoning and caveats go in the
README.

```openscad
// MARK: Dimensions

// Measure the device with calipers
item_width = 58; // mm
item_depth = 22.4; // mm
// (Do not add clearance here; tune the knobs below instead)
```

**The values in a source are whatever the user printed last**, not a reference design, and they
change all the time. Commit them as they stand: never revert, hold back, or stage around a value the
user changed. Do not pin them in documentation either (no "defaults to", no "ships sized for", and
no derived sizes copied out of the `echo`). A measured device is kept as a named parameter set
instead, because a measured device does not change.

## Parameter sets

Parameter sets are OpenSCAD's Customizer presets: a JSON file beside the source with the same base
name, `part/part.json`, holding one named set per device. The app lists them in the Customizer's
dropdown, and `-p part/part.json -P "Set name"` renders one from the command line.
`openconnect_item_holder` is the first example. Operational details learned setting it up:

- A set holds only the values that differ between devices; the rest come from the source.
- Write values as quoted strings and indent four spaces, the way the app saves the file, so a save
  from the Customizer does not rewrite every line.
- Use ASCII digits for numbers and unique keys within each JSON object. OpenSCAD selects the first
  set with a given name, while Python normally keeps the last. `build.py` rejects duplicate keys
  before validating the sets.
- A misspelled `-P` name renders the source's own values with no warning; check an echoed value. So
  does a misspelled parameter inside a set, and a value that does not parse (such as `"abc"` for a
  number, `"1"` for a boolean, or non-OpenSCAD numeric forms like `"nan"`, `"inf"`, and `"1_000"`).
  `build.py` checks every set against the source's `--export-format param` listing and strict finite
  numeric literal validation, failing on mismatches.
- The Customizer lists every top-level literal before the first module, standard dimensions
  included. A `/* [Hidden] */` line before interface constants, derived values, and internal seam
  constants hides everything below it.
- JSON cannot carry an SPDX line, and a save from the app would drop any extra key, so
  [`LICENSE`](../LICENSE) names parameter sets as designs instead.
- `build.py` builds the source's own values as `part.stl` and `part.png`, then each set as
  `part_<set>.stl` and `.png`, with the set's name lowercased and every run of other characters
  turned to `_`. All of them are tracked artifacts. The source's own pair usually duplicates
  whichever set was printed last, which is expected. The source still renders without the JSON,
  keeping every `.scad` self-contained.
- Renaming or deleting a set leaves its old pair behind. The build warns about any STL or PNG in the
  folder that no source or set produces; delete those by hand with the JSON change.

## Rounding corners and edges

Every exposed vertical edge and every top edge of a wall gets a radius; both are free to print. The
exceptions:

- An edge on the bed gets a 45° chamfer, not a round. A round starts out tangent to the plate, the
  worst overhang there is, and it fights elephant's foot.
- A downward-facing edge in the air stays square or gets a 45° chamfer. Rounding the underside of a
  ledge or roof sweeps through every angle past 45°.
- An inside corner that something seats in gets a relief cut, not a fillet, or the seated part rides
  up on it. An inside corner nothing seats in may take a fillet, and is stronger for it.
- An interface stays exactly as its standard draws it: openConnect slots, openGrid snaps, and any
  face that has to bear flat on something.
- A radius under about 0.5 mm prints as a sharp corner anyway, so skip it.

Each radius gets a knob and an `assert()` that keeps it inside the material it rounds, followed by
the mesh check, since every rounding is one more cut that can leave slivers.

## Geometry hygiene

- Guard derived geometry with `assert()` for interferences and overhangs, and `echo()` the derived
  values so they can be sanity-checked against the physical part before printing.
- No two solids in a union may present a face in the same plane. Coincident faces leave the boolean
  a seam to pad with zero-area facets, and the export can come out with edges only one facet uses.
  Bury that plane by overlapping the solids (like `post_overlap` in `foot_with_post`), loft stacked
  profiles as one `polyhedron`, or express the part as one solid with its shape cut out of it (like
  `zip_tie_corner_block_sleeves`). Verify with `.venv/bin/python scripts/overhangs.py part.stl`.
- Sloped faces stay at or under 45° from vertical so the part prints without supports, with angles
  fixed by construction. See [overhangs and mesh checks](overhangs.md).
