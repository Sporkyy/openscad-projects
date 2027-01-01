<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# scad-projects

![Landscape blueprint of a spork with dimension lines and measurements](assets/spork-blueprint.webp)

Parametric OpenSCAD models for 3D-printed parts, mostly one-off fixes for things around the house.
Each project has its own directory, holding a self-contained `.scad` source per part with its
`.stl`, preview image and `README.md` beside it — one source where the project is one part, and one
each where parts are printed and used together. Measured dimensions are variables at the top of the
source.

Every model is written to be measured with **calipers**. Parameters are always things a caliper can
physically reach — outside diameters, clear gaps, edge-to-edge spans — never a center-to-center
distance or a dimension inside a hollow part. Anything like that gets derived instead.

Each project's README gives a measuring table naming the **caliper size** every parameter needs.
Capacity is the number printed on the tool and it reads nothing past that: 6 in is 150 mm, 8 in is
200 mm, 12 in is 300 mm. A value within a few millimetres of a capacity wants the next size up,
since the jaws run out before the scale does.

That column is a sanity check as much as a shopping list, and it is worth using if you don't think
natively in millimetres. If a parameter's shipped value would need a bigger caliper than the one in
your hand, then whatever you measured instead was probably not the dimension being asked for.
`post_clear_gap` on the brace is a gap between the posts rather than a span across them for exactly
that reason — the span is unreachable, so the number that came back was a gap.

## Where the documentation lives

Four levels, chosen by how long a fact outlives the thing it describes.

- **This file is a catalogue.** One card per project: what it is, and links to its mesh and source.
  It stays scannable as parts accumulate.
- **A `README.md` beside each part** carries the full treatment — measuring table, tuning guidance,
  print notes — and GitHub renders it when you browse into the directory. Every project has one.
- **A top-level subject file** holds knowledge spanning parts that outlives any of them. There are
  three so far. **[OPENGRID.md](OPENGRID.md)** covers the openGrid system — tile and snap
  thicknesses, the full snap profile as a table, the openConnect slot, print-orientation rules,
  licensing across a mixed-licence ecosystem, how to verify a reimplementation against the reference
  generator, and the assumptions that looked right and were not.
  **[WALLCONTROL.md](WALLCONTROL.md)** covers Wall Control slotted steel pegboard dimensions, the
  clean-room two-row vertical hook profile, flat print-strength rules, and the licensing boundary
  with NC-SA ecosystems. **[OPENSCAD.md](OPENSCAD.md)** covers launching OpenSCAD on macOS — why a
  sandboxed launch crashes in Qt's startup, how to tell that from a geometry failure, and what the
  build helper prints when it happens.
- **`docs/` holds repository workflow and tooling guides** linked from [AGENTS.md](AGENTS.md):
  [rendering and formatting](docs/rendering.md), [overhangs and mesh checks](docs/overhangs.md),
  [design conventions](docs/design-conventions.md), [Python and Markdown tooling](docs/tooling.md),
  and [documentation and licensing](docs/documentation-and-licensing.md).

## Projects

### Adhesive mounting disc

[![Adhesive mounting disc preview](adhesive_mounting_disc/adhesive_mounting_disc.png)](adhesive_mounting_disc/adhesive_mounting_disc.stl)

[Documentation](adhesive_mounting_disc/README.md) ·
[STL](adhesive_mounting_disc/adhesive_mounting_disc.stl) ·
[source](adhesive_mounting_disc/adhesive_mounting_disc.scad)

A disc that sticks to the back of a TV with a circular adhesive pad and accepts a screw through an
openGrid tile into a blind pilot bore. Its diameter extends beyond the adhesive, and its thickness
is derived from the bore depth plus a solid floor of at least 1 mm.

### AMS Lite heater shelves

[Design plan and measurements needed](ams_lite_heater_shelves/README.md)

A proposed two-tier workbench rack for two SUNLU AMS Lite Heaters feeding an A1 and an A1 mini.
Spare 1-inch dowels form the frame and shelf slats, with printed fittings, room for the fold-down
doors, and headroom for the lower heater's PTFE tubes to rise and turn toward the printer.

### Cereal box elevated floor

[![Cereal box elevated floor preview](cereal_box_elevated_floor/cereal_box_elevated_floor.png)](cereal_box_elevated_floor/cereal_box_elevated_floor.stl)
[![Cereal box hygrometer mount preview](cereal_box_elevated_floor/cereal_box_hygrometer_mount.png)](cereal_box_elevated_floor/cereal_box_hygrometer_mount.stl)

[Documentation](cereal_box_elevated_floor/README.md) ·
[floor STL](cereal_box_elevated_floor/cereal_box_elevated_floor.stl) ·
[floor source](cereal_box_elevated_floor/cereal_box_elevated_floor.scad) ·
[mount STL](cereal_box_elevated_floor/cereal_box_hygrometer_mount.stl) ·
[mount source](cereal_box_elevated_floor/cereal_box_hygrometer_mount.scad)

A two-part perforated elevated floor and sliding-dovetail rectangular hygrometer mount for gradually
narrowing 4 L cereal boxes. Loose silica desiccant sits beneath the floor, while six gusseted hollow
legs accept TPU feet from [`foot_with_post`](foot_with_post/README.md).

### Dowel end cap

[![Dowel end cap preview](dowel_endcap/dowel_endcap.png)](dowel_endcap/dowel_endcap.stl)

[Documentation](dowel_endcap/README.md) · [STL](dowel_endcap/dowel_endcap.stl) ·
[source](dowel_endcap/dowel_endcap.scad)

A blind socket that closes off the end of a dowel: a plain cylinder with a cylindrical recess bored
into one end, so the dowel pushes in until it bottoms out and the remaining material caps it.

### Foot with post

[![Foot with post preview](foot_with_post/foot_with_post.png)](foot_with_post/foot_with_post.stl)

[Documentation](foot_with_post/README.md) · [STL](foot_with_post/foot_with_post.stl) ·
[source](foot_with_post/foot_with_post.scad)

A TPU foot that plugs into a socket already in the bottom of whatever it holds up. Two stacked
cylinders: the lower and wider one stands on the floor and lifts the object by its own height, the
upper and narrower one is the plug.

### Jar funnel top

[Design notes and measurements needed](jar_funnel_top/README.md)

Not yet modelled. A funnel that screws onto a wide-mouth plastic jar in place of its lid, making a
benchtop bin for purge and print scraps. The directory holds how to identify the jar's neck finish,
the thread and flare constraints for a support-free print, and the measurements still to take.

### Monitor lightbar spacer

[![Monitor lightbar spacer preview](monitor_lightbar_spacer/monitor_lightbar_spacer.png)](monitor_lightbar_spacer/monitor_lightbar_spacer.stl)

[Documentation](monitor_lightbar_spacer/README.md) ·
[STL](monitor_lightbar_spacer/monitor_lightbar_spacer.stl) ·
[source](monitor_lightbar_spacer/monitor_lightbar_spacer.scad)

A vented rear-step spacer that sits behind a thin OLED panel (such as a 42-inch LG C5) so a
clamp-style monitor light bar (such as a BenQ ScreenBar Halo 2) has a flat top deck and continuous
rear counterweight face without touching the front bezel. A side-exhaust plenum with 45°-gabled
intake ports keeps top housing vents breathing while leaving the front face flat for adhesive pads.

### openConnect item holder

[![openConnect item holder preview](openconnect_item_holder/openconnect_item_holder.png)](openconnect_item_holder/openconnect_item_holder.stl)

[Documentation](openconnect_item_holder/README.md) ·
[STL](openconnect_item_holder/openconnect_item_holder.stl) ·
[source](openconnect_item_holder/openconnect_item_holder.scad)

An open-topped box that hangs a device on an openGrid board by openConnect slots in its back, sized
from three caliper measurements of the device. The device stands on a lip around a cord hole in the
floor, so it cannot slip out underneath, a cut down the front leaves its ports reachable, and a cord
slot out through the front lets it go in already plugged in.

The slot is mitufy's openConnect slot, rebuilt under CC BY 4.0 and checked against the generator,
with its two flat ceilings turned to 45° so it prints upright without supports.

### openConnect cable saddle

[![openConnect cable saddle preview](openconnect_cable_saddle/openconnect_cable_saddle.png)](openconnect_cable_saddle/openconnect_cable_saddle.stl)

[Documentation](openconnect_cable_saddle/README.md) ·
[STL](openconnect_cable_saddle/openconnect_cable_saddle.stl) ·
[source](openconnect_cable_saddle/openconnect_cable_saddle.scad)

A small garden-hose-style hanger for a coiled cable: a curved saddle the coil drapes over, with a
lip so it cannot slide off, standing out from a back plate with openConnect slots. Sized from the
coil's inside diameter and thickness, plate and slot count included. It prints on its side, which
keeps the saddle within 45° and runs the layer lines along the arm.

### openConnect captive holder

[![openConnect captive holder body preview](openconnect_captive_holder/openconnect_captive_holder.png)](openconnect_captive_holder/openconnect_captive_holder.stl)

[Documentation](openconnect_captive_holder/README.md) · body:
[STL](openconnect_captive_holder/openconnect_captive_holder.stl) ·
[source](openconnect_captive_holder/openconnect_captive_holder.scad) · lid:
[STL](openconnect_captive_holder/openconnect_captive_holder_lid.stl) ·
[source](openconnect_captive_holder/openconnect_captive_holder_lid.scad)

A two-part closed-top openConnect holder that locks a frequently touched device in place with a
screwed-on lid. Blind bores in the back wings take heat-set inserts clear of the openConnect slots,
and the lid prints top-face-down with a registration plug and flush 90° countersinks.

### openConnect curved holder

[![openConnect curved holder preview](openconnect_curved_holder/openconnect_curved_holder.png)](openconnect_curved_holder/openconnect_curved_holder.stl)

[Documentation](openconnect_curved_holder/README.md) ·
[STL](openconnect_curved_holder/openconnect_curved_holder.stl) ·
[source](openconnect_curved_holder/openconnect_curved_holder.scad)

An open-topped cradle for rounded-corner devices such as the Apple TV 4K (2026) that hangs on an
openGrid board via flush openConnect slots. Inside arcs conform to the device's corners while
outside 45° tangent bevels reach a flat base, printing upright without supports; a wide front cord
slot and 45°-peaked side windows keep cables and microphones clear.

### openGrid adhesive snap

[![openGrid adhesive snap preview](opengrid_adhesive_snap/opengrid_adhesive_snap.png)](opengrid_adhesive_snap/opengrid_adhesive_snap.stl)

[Documentation](opengrid_adhesive_snap/README.md) ·
[STL](opengrid_adhesive_snap/opengrid_adhesive_snap.stl) ·
[source](opengrid_adhesive_snap/opengrid_adhesive_snap.scad)

A full-thickness openGrid snap with a plain front for a double-sided adhesive dot, to stick a small
object such as a remote to any cell of a mounted board. A thin lip over the tile face, bevelled on
its tile side, gives a screwdriver somewhere to pry, so the snap comes out from the front with
nothing cut into the standard profile.

### openGrid multipart cable screw clamp

[![Exploded cable screw clamp preview](assets/opengrid-cable-screw-clamp.webp)](opengrid_cable_screw_clamp/README.md)

[Documentation](opengrid_cable_screw_clamp/README.md) ·
[Ring STL](opengrid_cable_screw_clamp/clamp_ring.stl) ·
[Ring source](opengrid_cable_screw_clamp/clamp_ring.scad) ·
[Fork STL](opengrid_cable_screw_clamp/clamp_fork.stl) ·
[Fork source](opengrid_cable_screw_clamp/clamp_fork.scad) ·
[Snap STL](opengrid_cable_screw_clamp/clamp_snap.stl) ·
[Snap source](opengrid_cable_screw_clamp/clamp_snap.scad)

A self-contained three-part cable clamp for openGrid. A sideways-printed fork superglues via a
centered rectangular tenon into the through-mortise of a thin-lip full openGrid snap, paired with a
matched reversible ring nut carrying a 2-start 45° trapezoidal thread and finger flutes.

### openGrid magnet snaps

[![openGrid magnet snaps preview](opengrid_magnet_snap/opengrid_magnet_snap_back.png)](opengrid_magnet_snap/opengrid_magnet_snap_back.stl)

[Documentation](opengrid_magnet_snap/README.md) · back:
[STL](opengrid_magnet_snap/opengrid_magnet_snap_back.stl) ·
[source](opengrid_magnet_snap/opengrid_magnet_snap_back.scad) · front:
[STL](opengrid_magnet_snap/opengrid_magnet_snap_front.stl) ·
[source](opengrid_magnet_snap/opengrid_magnet_snap_front.scad)

Two full-thickness openGrid snaps carrying a disc magnet instead of a connector, differing only in
which face the magnet is on. Drop one into a cell and that cell becomes a magnetic pad, so a board
hangs off steel with no fastener and no adhesive. The back face variant is the one that sticks a
tile to steel; the front face variant presents its magnet outward instead.

The snap profile is not original work — it is the openGrid standard, rebuilt from mitufy's generator
under CC BY 4.0 and checked against it by boolean difference. See [OPENGRID.md](OPENGRID.md) for the
system as a whole.

### openGrid mount for a triple 4-tier bookshelf

[Design notes and measurements needed](triple_4_tier_book_shelf_opengrid_mount/README.md)

Not yet modelled. The directory holds the design decision — hook the frame's rungs with vertical
rails rather than taping to the posts, letting the rails adapt between the shelf's arbitrary post
spacing and openGrid's 28 mm pitch — and the list of measurements still to take.

### Pencil rest

[![Pencil rest preview](pencil_rest/pencil_rest.png)](pencil_rest/pencil_rest.stl)

[Documentation](pencil_rest/README.md) · [STL](pencil_rest/pencil_rest.stl) ·
[source](pencil_rest/pencil_rest.scad)

A block with a cradle down its top, to park a pencil on the desk instead of letting it roll off. The
block's height falls out of the cradle rather than the cradle being fitted into a height, and a
notch cut clean through the middle is what makes the pencil possible to pick up again.

### Round washer

[![Round washer preview](round_washer/round_washer.png)](round_washer/round_washer.stl)

[Documentation](round_washer/README.md) · [STL](round_washer/round_washer.stl) ·
[source](round_washer/round_washer.scad)

A flat round washer with a concentric through bore. Set the inner diameter, outer diameter, and
thickness directly, with small 45° outer edge bevels. Fit, load capacity, and long-term creep remain
untested.

### Shelf tube coupler and brace

[![Shelf tube coupler and brace preview](shelf_tube_coupler/shelf_tube_coupler.png)](shelf_tube_coupler/shelf_tube_coupler.stl)

[Documentation](shelf_tube_coupler/README.md) · coupler:
[STL](shelf_tube_coupler/shelf_tube_coupler.stl) ·
[source](shelf_tube_coupler/shelf_tube_coupler.scad) · brace:
[STL](shelf_tube_coupler/shelf_tube_brace.stl) · [source](shelf_tube_coupler/shelf_tube_brace.scad)

Two parts that tie a pair of adjacent Turn-N-Tube wire shelf units into one rigid assembly,
replacing zip ties. The coupler is a collar holding two posts a fixed distance apart; the brace is
the diagonal third link that stops the pair shearing. Couplers alone leave a four-bar linkage no
number of them can close, so one brace makes the pair rigid however many levels are coupled.

### Shelf tube wall anchor

[![Shelf tube wall anchor preview](shelf_tube_anchor/shelf_tube_anchor.png)](shelf_tube_anchor/shelf_tube_anchor.stl)

[Documentation](shelf_tube_anchor/README.md) · [STL](shelf_tube_anchor/shelf_tube_anchor.stl) ·
[source](shelf_tube_anchor/shelf_tube_anchor.scad)

A collar that slips over one vertical post and carries a lug with a zip tie channel bored through
it, so the tie holding the post back to the wall never has to go around the post. The channel is a
U-turn rather than a straight bore, which puts the tie's pull on an island of material across a half
turn instead of on two corner tips.

### Single screwdriver holder

[![Single screwdriver holder preview](single_screwdriver_holder/single_screwdriver_holder.png)](single_screwdriver_holder/single_screwdriver_holder.stl)

[Documentation](single_screwdriver_holder/README.md) ·
[STL](single_screwdriver_holder/single_screwdriver_holder.stl) ·
[source](single_screwdriver_holder/single_screwdriver_holder.scad)

A side-loading socket for one long screwdriver: slide the shaft in from the front, then lower the
handle into its pocket. An optional middle bore clears a hex bolster, and a rear channel slips over
an accessory hanger strip. Example dimensions are ready to adjust to your screwdriver and hanger.

### Square washer

[![Square washer preview](square_washer/square_washer.png)](square_washer/square_washer.stl)

[Documentation](square_washer/README.md) · [STL](square_washer/square_washer.stl) ·
[source](square_washer/square_washer.scad)

A flat square washer with a centred round through bore. Set the inner diameter, square side length,
and thickness directly; the example dimensions are ready to adjust to your application.

### Sterilite 20 qt drybox

[Design plan and options](sterilite_20qt_drybox/README.md)

Not yet modelled. Planning notes comparing impact-resistant rail layouts (corner Schedule 40 PVC
pipes on the floor vs low-rail 1-inch wooden dowels on squat TPU shock blocks), enclosed desiccant
cartridge placements (perforated inside-pipe cylinders, rib-keyed underside-of-lid shear pods,
pull-out end-wall cassette, and floor tray/wedges), and a broadside-facing hygrometer clip for 20 qt
Sterilite Gasket Boxes.

### Wall Control tape holder

[![Wall Control tape holder left preview](wallcontrol_tape_holder/wallcontrol_tape_holder_left.png)](wallcontrol_tape_holder/wallcontrol_tape_holder_left.stl)
[![Wall Control tape holder right preview](wallcontrol_tape_holder/wallcontrol_tape_holder_right.png)](wallcontrol_tape_holder/wallcontrol_tape_holder_right.stl)

[Documentation](wallcontrol_tape_holder/README.md) ·
[left STL](wallcontrol_tape_holder/wallcontrol_tape_holder_left.stl) ·
[left source](wallcontrol_tape_holder/wallcontrol_tape_holder_left.scad) ·
[right STL](wallcontrol_tape_holder/wallcontrol_tape_holder_right.stl) ·
[right source](wallcontrol_tape_holder/wallcontrol_tape_holder_right.scad)

A mirrored pair of monolithic Wall Control tape rack brackets built around a clean-room two-row
vertical hook profile so hooks, braced truss, and dowel cradle print flat with no cross-layer
T-joint and no supports. Blind captured sockets retain imperial wooden dowels without separate end
caps, and switch to through-holes when reusing dowels with caps.

### Zip tie corner blocks and sleeves

[![Zip tie corner blocks and sleeves preview](zip_tie_corner_blocks/zip_tie_corner_blocks.png)](zip_tie_corner_blocks/zip_tie_corner_blocks.stl)

[Documentation](zip_tie_corner_blocks/README.md) · blocks:
[STL](zip_tie_corner_blocks/zip_tie_corner_blocks.stl) ·
[source](zip_tie_corner_blocks/zip_tie_corner_blocks.scad) · sleeves:
[STL](zip_tie_corner_blocks/zip_tie_corner_block_sleeves.stl) ·
[source](zip_tie_corner_blocks/zip_tie_corner_block_sleeves.scad)

A corner shoe that carries a zip tie around a square object instead of letting the tie grab the
corner, with an optional slip-on sleeve to protect the finish underneath. Proportioned for a nylon
tie rather than the woven strap the same idea usually serves.

## Working with these

On a fresh clone, install the system packages and create the environment from the repository root:

```sh
make bootstrap
```

`make bootstrap` runs `make system-deps`, which installs whichever of Python 3.14, OpenSCAD, and
Node.js (with npm) are missing through Homebrew, MacPorts, or pacman, then `make install`. It
reports scadformat, which has no package, for a manual install. Homebrew is used when both macOS
managers exist; set `PKG_MANAGER=port` to choose MacPorts. `./scripts/install-deps.sh --dry-run`
prints the install command. The VS Code task _Install Project Requirements_ runs `make bootstrap`.

`make install` creates `.venv` and installs the pinned developer tools. Once Python is installed,
the VS Code task _Set Up venv and Install Requirements_ runs the same setup. Re-run it after
`requirements-dev.txt` changes; no environment activation is needed. See
[docs/tooling.md](docs/tooling.md) for the pinned Python and Markdown setup.

Regenerate every tracked STL and preview image, including one pair per Customizer parameter set:

```sh
.venv/bin/python scripts/build.py
```

The default VS Code build task, _Build all objects_, runs the same command. With an OpenSCAD source
active, or its parameter sets JSON, _Build current object_ rebuilds only that object and its sets.
Set `OPENSCAD` to the CLI executable path if the script cannot find the installation.

On macOS, agents must run OpenSCAD and the build helper outside their execution sandbox, including
version checks. Sandboxed launches have caused startup crashes and preview failures. See
[OpenSCAD launch and troubleshooting](OPENSCAD.md) for the procedure, cause, and verified results.

All requested models are staged before any tracked artifacts are replaced; repeating a source path
builds it only once. If publishing fails, the build restores the previous artifacts. If that
rollback also fails, it preserves `.previous.tmp.stl` and `.previous.tmp.png` recovery files beside
the source and refuses to overwrite them on a later build. Restore each preserved file to its
corresponding artifact, or move it somewhere safe, before retrying.

Each model `echo`s its derived dimensions and `assert`s against interferences, so check the console
output against the real part before committing to a print.

Every part is designed to print without supports, which is a constraint on the geometry rather than
a slicer setting. The build checks each object it exports and warns about any surface hanging past
45° from vertical, naming the angle and the height it occurs at. It is only a warning — the export
is still written, so the warning is there to be read rather than to stop anything. The same pass
warns about open edges, inconsistent winding, and degenerate facets. These mesh warnings also leave
the exports available for inspection. See [docs/overhangs.md](docs/overhangs.md) for the full
overhang rules and mesh-check details.

To check a mesh on its own, or to see the shallow surfaces the build stays quiet about:

```sh
.venv/bin/python scripts/overhangs.py dowel_endcap/dowel_endcap.stl
```

The standalone check also reports mesh closure. It exits non-zero for an overhang past the limit, an
open or inconsistently wound surface, or a mesh with no non-degenerate facets. Empty, truncated, and
non-finite binary STL geometry is reported as an input error.

Chamfers and lead-ins are written with their run equal to their rise, so they sit at exactly 45°
whatever value the knob is given. Try a variant without editing the file using `-D`:

```sh
/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD -o /tmp/shelf_tube_coupler.stl -D 'shelf_gap=12' shelf_tube_coupler/shelf_tube_coupler.scad
```

A failed assertion means the numbers don't make a printable part, not that something is broken — a
`post_clear_gap` filled in with a span measured across the posts instead of between them, for
instance, describes a brace two tube diameters too long, which on these shelves is enough to fail
the print-bed check. Adjust the flagged parameter and re-render.

Source is formatted with [scadformat](https://github.com/hugheaves/scadformat). It leaves a
`.scadbak` beside each file it touches; the _Clean .scadbak backups_ VS Code task clears them.

The OpenSCAD source is canonical. Its generated binary STL and PNG preview are tracked beside it so
GitHub can display the object and offer the mesh for download. Bambu Studio `.3mf` projects contain
slicer preferences, stay ignored, and are never generated or distributed by this project. See
[docs/rendering.md](docs/rendering.md) for `scadformat`, the manifold gate, and print-prep
conventions.

## License

Two licences, one for each kind of work in here. See [LICENSE](LICENSE) for the boundary and the
reasoning, and [LICENSES/](LICENSES/) for the full texts.

|                                                                                                                    |               |
| ------------------------------------------------------------------------------------------------------------------ | ------------- |
| Printable objects and documentation — `.scad`, `.stl`, `.png`, every Markdown document, and other design artifacts | **CC BY 4.0** |
| Software and repository tooling — `scripts/`, `tests/`, `.vscode/`, and repository configuration                   | **MIT**       |

Those examples are inclusive rather than exhaustive. A per-file SPDX identifier controls whenever
one is present.

The openGrid snap profile in [opengrid_magnet_snap](opengrid_magnet_snap/),
[opengrid_adhesive_snap](opengrid_adhesive_snap/), and
[opengrid_cable_screw_clamp](opengrid_cable_screw_clamp/) is not original to this repository. It
derives from openGrid by David D ([opengrid.world](https://www.opengrid.world)) by way of
[mitufy's openGrid projects](https://github.com/mitufy/opengrid-projects), both CC BY 4.0 — the same
licence going out as coming in. Attribution and the statement of modification in each file header
are licence conditions rather than courtesies.
