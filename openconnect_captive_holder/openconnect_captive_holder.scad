// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// SPDX-FileCopyrightText: openConnect slot profile, mitufy, CC BY 4.0,
// for openGrid by David D, CC BY 4.0. See the header below.
// ============================================================
// openConnect captive holder: a two-part closed-top box that
// locks a frequently touched device on an openGrid board with
// openConnect slots in its back and a screwed-on top lid.
//
// Two M3 heat-set inserts drop into upward-opening blind bores
// in the back wings, clear of the openConnect slots at every
// height. Keep the shared Dimensions, Tuning, and Hardware
// values matched with openconnect_captive_holder_lid.scad so
// the lid, plug, and screw holes align.
//
// THE openConnect SLOT PROFILE IS NOT ORIGINAL WORK, AND THIS
// NOTICE IS A LICENCE CONDITION RATHER THAN A COURTESY. It is
// rebuilt in plain OpenSCAD from mitufy's openConnect library,
// so that this file can stand alone:
//   https://github.com/mitufy/opengrid-projects
//   lib/openconnect_lib.scad (CC BY 4.0)
// openConnect is mitufy's connector system for openGrid:
//   https://www.printables.com/model/1559478
// openGrid itself is by David D (https://www.opengrid.world,
// CC BY 4.0). Both licences require attribution and a
// statement of modification, so: the slot as used here IS
// MODIFIED, in the two ways described below. Keep this block
// with the file.
//
// Nothing in this file derives from mitufy's general holder,
// which is CC BY-SA 4.0, or from QuackWorks, which is CC BY-NC-SA
// 4.0. The captive holder body and lid are written from scratch.
//
// DEPARTURES FROM THE LIBRARY'S SLOT. Two, both because the
// slot stands upright in this part, where the library's slot
// has two flat ceilings, and neither touching the connector:
// - The seat roof. The pocket the connector's flange rests in
//   is flat across the top between its 45 deg chamfers, a 9 mm
//   ceiling. Here the chamfers run on until they meet in a
//   point. The flange then seats on the chamfers rather than the
//   flat, which sits it 0.04 mm higher and centres it; the extra
//   room above is never touched.
// - The mouth lead-in. Where the slot opens through the back
//   face, the top edge of the opening is a flat 0.8 mm ledge
//   7.4 mm wide. Here it is cut back at 45 deg toward the back
//   face. The connector's neck never reaches that edge, and the
//   45 deg face the flange bears on below it is unchanged.
// With both off (departures = false on openconnect_slot) the
// slot matches the library's to within 0.03 cubic mm, the
// difference being the library's own 0.005 mm overlaps.
//
// PRINT NOTES:
// - Print as modelled: floor on the plate, opening up, no
//   supports.
// - The worst overhang is 45 deg, on the slot chamfers, the
//   seat roof, and the mouth lead-in. Insert bores open upward.
// - Press heat-set inserts straight into the top wing bores,
//   insert the device, seat the matching lid, and fasten with
//   two flat-head M3 screws.
// ============================================================

// MARK: Dimensions

// Measure the device with calipers
item_width = 30.5; // mm
item_depth = 13.4; // mm
item_height = 38.2; // mm
// (Do not add clearance here; tune the knobs below instead)

// MARK: Tuning

// Clearance added to the measured width, depth, and height
width_clearance = 1; // mm
depth_clearance = 1; // mm
height_clearance = 0.4; // mm
// (A pocket prints slightly under size, so zero is a press fit)

// Front opening, leaving the top corners square under the lid
front_opening = true;
front_side_lip = 5; // mm, wall left at each side
front_lip_height = 15; // mm, wall left above the floor
front_opening_radius = 4.75; // mm, rounds the bottom corners

// Cord slot from the floor center out through the front
cord_slot = true;
cord_slot_width = 6; // mm
cord_slot_offset = 0; // mm, toward +x, right seen from the front
cord_slot_back_lip = 3; // mm, solid floor behind the slot end
cord_slot_radius = 3; // mm, rounds top corners of front wall cut

// Walls and outer corner rounding
wall_thickness = 2; // mm, sides, front, and behind the slots
floor_thickness = 2; // mm
corner_radius = 3; // mm, rounds the vertical outside edges

// Flare the back for at least two side-by-side connectors
flare_for_two_connectors = true;

// Matching lid interface (keep synced with lid source)
lid_thickness = 3.5; // mm
lid_plug_height = 1.6; // mm, seats inside the pocket top
lid_plug_clearance = 0.25; // mm, per side around the plug
lid_chamfer = 0.6; // mm, 45 deg chamfer on lid top edge

// Lock nubs
lock_every_slot = false;
// (False puts locks on the corner slots only; more hold tighter)

// openConnect slot fit, as mitufy's generator ships it
slot_side_clearance = 0.1; // mm
slot_depth_clearance = 0.1; // mm
slot_bridge_min = 0.8; // mm, thinnest lip at the slot mouth
slot_wall_min = 0.6; // mm, thinnest wall beside the slot mouth
// (Raise the clearances if the slots feel tight)

// MARK: Hardware

// Heat-set insert and flat-head screw dimensions
insert_od = 4.6; // mm, measured outside diameter of insert
insert_length = 5; // mm
insert_interference = 0.5; // mm, subtracted from insert_od
insert_wall_min = 2; // mm, solid plastic around the insert bore
bore_lead_in = 0.6; // mm, 45 deg funnel at the top of the bore
screw_relief_depth = 3; // mm, extra depth below insert for screw tip
screw_d = 3; // mm, nominal screw thread diameter
screw_head_d = 6; // mm, flat-head countersink diameter
screw_clearance = 0.4; // mm
screw_head_clearance = 0.4; // mm
countersink_recess = 0.2; // mm, seats head slightly below lid face
// (Verify insert_od and insert_length with calipers before printing)

// MARK: openConnect

// Keeps the Customizer panel to the settings above
/* [Hidden] */

// The connector head as mitufy's library defines it
oc_pitch = 28; // openGrid tile pitch
oc_head_bottom = 0.6; // Wide flange at the tip of the head
oc_head_middle = 1.4; // 45 deg taper from the flange to the neck
oc_head_top = 0.6; // Neck, where the head leaves its base
oc_head_width = 17; // Flange width
oc_head_height = 10.6; // Flange height, flat bottom to chamfered top
oc_head_chamfer = 4; // 45 deg chamfer on the flange's two top corners
oc_head_offset = 0.4; // Head sits this far above the tile centre
oc_nub_from_top = 7.2; // Lock nub position, down from the flange top
oc_nub_depth = 0.6; // How far a lock nub stands into the slot
oc_nub_tip = 1.2; // Nub tip width, before rounding
oc_nub_fillet = 0.8; // Nub tip and root rounding
oc_slide = 10.6; // How far the head travels from the ramp to its seat
oc_ramp_clearance = 0.8; // Entry ramp's margin around the flange
oc_ramp_peak = 4; // Height of the 45 deg peak above the ramp
// (The standard, not knobs: change one and the slot stops fitting a connector)

// MARK: Derived

t22 = tan(22.5); // Converts a 45 deg chamfer's offset into its leg change

inner_width = item_width + width_clearance;
inner_depth = item_depth + depth_clearance;
pocket_height = item_height + height_clearance;

// Slot layers, from the deepest out to the back face
slot_bottom = oc_head_bottom + slot_side_clearance * t22 + slot_depth_clearance;
slot_middle = oc_head_middle;
slot_top = oc_head_top - slot_side_clearance * t22;
slot_depth = slot_bottom + slot_middle + slot_top;

flange_w = oc_head_width + 2 * slot_side_clearance;
flange_h = oc_head_height + 2 * slot_side_clearance;
flange_chamfer = oc_head_chamfer + slot_side_clearance * (1 - t22);
neck_w = flange_w - 2 * oc_head_middle;
neck_chamfer = oc_head_chamfer - oc_head_middle * (1 - t22) + slot_side_clearance * (1 - t22);
flange_top = flange_w / 2 + oc_head_offset;
neck_top = neck_w / 2 + oc_head_offset;
seat_bottom = flange_top - flange_h; // Flange and neck share this flat bottom
track_end = seat_bottom - oc_slide - oc_ramp_clearance;

// Minimum-width lip at the mouth
mouth_top_widen = max(0, slot_bridge_min - slot_top);
mouth_side_widen = max(0, slot_bridge_min - slot_top);
mouth_nub_widen = max(0, slot_wall_min - slot_top);

nub_y = flange_top - oc_nub_from_top - slot_side_clearance;

back_thickness = slot_depth + wall_thickness;
body_width = inner_width + 2 * wall_thickness;
body_depth = inner_depth + wall_thickness + back_thickness;
body_height = floor_thickness + pocket_height + lid_plug_height;

// Heat-set insert bores and countersink envelope (shared with lid)
insert_bore_d = insert_od - insert_interference;
insert_bore_depth = insert_length + 0.5;
bore_total_depth = insert_bore_depth + screw_relief_depth;
screw_hole_d = screw_d + screw_clearance;
countersink_d = screw_head_d + screw_head_clearance;
countersink_depth = (countersink_d - screw_hole_d) / 2;

boss_r = max(insert_bore_d / 2 + insert_wall_min, countersink_d / 2 + 1.5);
boss_x = inner_width / 2 + boss_r;
boss_y = -(slot_depth + boss_r + 0.5);

// The entry ramp sits below the seat by the slide, and off to the nub side
ramp_x = -(oc_ramp_clearance + slot_middle);
ramp_top = flange_top - oc_slide;
front_split = seat_bottom - oc_slide;
seat_apex = flange_top - flange_chamfer + flange_w / 2;

// How far one slot's cut reaches from its cell centre
slot_reach_left = oc_ramp_clearance + slot_middle - ramp_x + flange_w / 2;
slot_reach_right = flange_w / 2;
slot_reach_up = seat_apex;
slot_reach_down = -track_end;

// Centred slot grid keeping wall_thickness clear all round
slot_side_margin = corner_radius + wall_thickness + max(slot_reach_left, slot_reach_right);
slot_flat_half_height = body_height / 2 - wall_thickness;
body_slot_columns = floor((body_width - 2 * slot_side_margin) / oc_pitch) + 1;
slot_columns = flare_for_two_connectors ? max(2, body_slot_columns) : body_slot_columns;
back_width = flare_for_two_connectors ? max(body_width, oc_pitch + 2 * slot_side_margin) : body_width;
flare_depth = min(body_depth, max(back_thickness, 2 * corner_radius + wall_thickness));
slot_rows = floor((slot_flat_half_height - max(slot_reach_up, slot_reach_down)) / (oc_pitch / 2)) + 1;

// Cord slot bounds
cord_left = cord_slot_offset - cord_slot_width / 2;
cord_right = cord_slot_offset + cord_slot_width / 2;
cord_end_y = -back_thickness - cord_slot_back_lip;
cord_center_y = cord_end_y - cord_slot_width / 2;
cord_slot_reach = abs(cord_slot_offset) + cord_slot_width / 2;

// Thinnest point of a rounded outside corner on the diagonal
corner_material = corner_radius <= wall_thickness ? wall_thickness : corner_radius - (corner_radius - wall_thickness) * sqrt(2);

$fa = 2;
$fs = 0.25;
eps = 0.01;
hull_fn = 36; // Fixed circle segments so body and lid hull match 1-to-1

// MARK: Checks

assert(item_width > 0 && item_depth > 0 && item_height > 0, "Device dimensions must be positive");
assert(width_clearance >= 0 && depth_clearance >= 0 && height_clearance >= 0, "Clearances cannot be negative");
assert(wall_thickness >= 1.2 && floor_thickness >= 1.2, "Walls under 1.2 mm are three lines or fewer");
assert(corner_material >= 1.2, "corner_radius thins the outside corners below 1.2 mm");
assert(corner_radius >= 0 && 2 * corner_radius < body_width && 2 * corner_radius < body_depth, "corner_radius must be non-negative and fit inside the body");
assert(lid_plug_height >= 0, "lid_plug_height cannot be negative");

assert(insert_od > 0 && insert_length > 0 && insert_interference >= 0, "Insert dimensions must be valid");
assert(insert_bore_d > screw_hole_d, "insert_bore_d must exceed screw_hole_d");
assert(insert_bore_depth > bore_lead_in && bore_lead_in >= 0, "insert_bore_depth must exceed bore_lead_in");
assert(screw_relief_depth >= 0 && bore_total_depth < body_height - floor_thickness, "Insert bore runs into the floor");
assert(abs(boss_y) - insert_bore_d / 2 >= slot_depth + wall_thickness, "Insert bore cuts too close to openConnect slots");
assert(countersink_d > screw_hole_d && lid_thickness >= countersink_recess + countersink_depth + 1.2, "lid_thickness leaves too little material under the screw head");

assert(!front_opening || front_opening_radius >= 0, "front_opening_radius cannot be negative");
assert(!front_opening || (front_side_lip > 0 && 2 * front_side_lip < inner_width - 2 * front_opening_radius), "front_side_lip leaves no opening");
assert(!front_opening || (front_lip_height > 0 && front_lip_height < pocket_height + lid_plug_height - front_opening_radius), "front_lip_height leaves no opening");

assert(!cord_slot || (cord_slot_width > 0 && cord_slot_back_lip >= 0 && cord_slot_back_lip + cord_slot_width / 2 <= inner_depth), "cord_slot runs past the pocket floor");
assert(!cord_slot || (cord_slot_radius >= 0 && (!front_opening || cord_slot_radius <= front_lip_height)), "cord_slot_radius runs past the strip under the front opening");
assert(!cord_slot || !front_opening || cord_slot_reach + cord_slot_radius <= inner_width / 2 - front_side_lip - front_opening_radius, "cord_slot misses the flat bottom of the front opening");
assert(!cord_slot || cord_slot_reach <= inner_width / 2, "cord_slot runs outside the pocket width");

assert(slot_columns >= 1 && slot_rows >= 1, "Back is too small for a single openConnect slot");
assert(track_end < front_split && front_split < ramp_top - flange_chamfer, "Front of the slot is no longer a plain run");
assert(flange_w / 2 - flange_chamfer - oc_ramp_peak > 0, "Ramp peak overruns its own top");

echo(str("Pocket: ", inner_width, " x ", inner_depth, " x ", pocket_height, " mm (W x D x H, under lid plug)"));
echo(str("Body: ", back_width, " x ", body_depth, " x ", body_height, " mm (W x D x H)"));
if (back_width > body_width)
  echo(str("Back flare: ", (back_width - body_width) / 2, " mm per side"));
echo(str("Boss centres: x = +/-", boss_x, " mm, y = ", boss_y, " mm, insert bore ", insert_bore_d, " x ", insert_bore_depth, " mm (total ", bore_total_depth, " mm)"));
echo(str("Back wall: ", back_thickness, " mm, slot depth ", slot_depth, " mm"));
echo(str("Slots: ", slot_columns, " x ", slot_rows, " on ", oc_pitch, " mm pitch, locks on ", lock_every_slot ? "every slot" : "the corners"));
echo(str("Front opening: ", front_opening ? str(inner_width - 2 * front_side_lip, " mm wide, from ", front_lip_height, " mm above the floor") : "none"));
echo(str("Cord slot: ", cord_slot ? str(cord_slot_width, " mm wide, ", cord_slot_offset, " mm off centre, ", cord_slot_back_lip, " mm from back wall") : "none"));
echo(str("Thinnest outside corner: ", corner_material, " mm"));

// MARK: openConnect slot

// Built in slot coordinates: x across, y slide direction, z out of wall

function top_chamfered(x0, x1, y0, y1, cl, cr) =
  [
    [x0, y0],
    [x1, y0],
    [x1, y1 - cr],
    [x1 - cr, y1],
    [x0 + cl, y1],
    [x0, y1 - cl]
  ];

mouth_x0 = -neck_w / 2 - mouth_nub_widen;
mouth_x1 = neck_w / 2 + mouth_side_widen;
mouth_top = neck_top + mouth_top_widen;
mouth_chamfer_nub = neck_chamfer + mouth_top_widen + mouth_nub_widen;
mouth_chamfer_side = neck_chamfer + mouth_top_widen + mouth_side_widen;

deep_outline = top_chamfered(-flange_w / 2, flange_w / 2, track_end, flange_top, flange_chamfer, flange_chamfer);
neck_outline = top_chamfered(-neck_w / 2, neck_w / 2, track_end, neck_top, neck_chamfer, neck_chamfer);
mouth_outline = top_chamfered(mouth_x0, mouth_x1, track_end, mouth_top, mouth_chamfer_nub, mouth_chamfer_side);

ramp_l = ramp_x - flange_w / 2 - oc_ramp_clearance;
ramp_r = ramp_x + flange_w / 2 + oc_ramp_clearance;
ramp_peak_y = ramp_top + oc_ramp_peak + oc_ramp_clearance;
ramp_side_r = ramp_x + flange_w / 2 + ramp_top - flange_chamfer + oc_ramp_clearance * sqrt(2);
ramp_side_l = -(ramp_x - flange_w / 2) + ramp_top - flange_chamfer + oc_ramp_clearance * sqrt(2);
ramp_outline = [
  [ramp_l, track_end],
  [ramp_r, track_end],
  [ramp_r, ramp_side_r - ramp_r],
  [ramp_side_r - ramp_peak_y, ramp_peak_y],
  [ramp_peak_y - ramp_side_l, ramp_peak_y],
  [ramp_l, ramp_side_l + ramp_l],
];

function arc(c, r, a0, a1, n = 8) =
  [
    for (k = [0:n])
      let (a = a0 + (a1 - a0) * k / n)
        c + r * [cos(a), sin(a)]
  ];

function arc_steps(r, span) =
  max(4, ceil(min(abs(span) / $fa, PI * r * abs(span) / 180 / $fs)));

nub_root_half = oc_nub_tip / 2 + oc_nub_depth;
nub_setback = oc_nub_fillet * t22;
nub_outline = concat([
  [nub_root_half + nub_setback, -eps]
], arc([nub_root_half + nub_setback, oc_nub_fillet], oc_nub_fillet, 270, 225), arc([oc_nub_tip / 2 - nub_setback, oc_nub_depth - oc_nub_fillet], oc_nub_fillet, 45, 90), arc([-oc_nub_tip / 2 + nub_setback, oc_nub_depth - oc_nub_fillet], oc_nub_fillet, 90, 135), arc([-nub_root_half - nub_setback, oc_nub_fillet], oc_nub_fillet, 315, 270), [
  [-nub_root_half - nub_setback, -eps]
]);

module lock_nub() {
  lean = slot_middle - oc_nub_depth;
  translate([-flange_w / 2, nub_y, 0]) {
    translate([0, 0, -eps])
      linear_extrude(slot_bottom + eps)
        nub_2d();
    translate([0, 0, slot_bottom])
      multmatrix([
        [1, 0, lean / slot_middle, 0],
        [0, 1, 0, 0],
        [0, 0, 1, 0]
      ])
        linear_extrude(slot_middle)
          nub_2d();
  }
  module nub_2d() {
    polygon([
      for (p = nub_outline)
        [p[1], -p[0]]
    ]);
  }
}

module stack(outlines, zs, axis = "z") {
  n = len(outlines[0]);
  m = len(outlines);
  polyhedron(points = [
    for (k = [0:m - 1], p = outlines[k])
      axis == "x" ? [zs[k], p[0], p[1]] : axis == "y" ? [p[0], -zs[k], p[1]] : [p[0], p[1], zs[k]]
  ], faces = concat([
    [
      for (i = [0:n - 1])
        i
    ]
  ], [
    [
      for (i = [n - 1:-1:0])
        (m - 1) * n + i
    ]
  ], [
    for (k = [0:m - 2], i = [0:n - 1])
      [k * n + i, (k + 1) * n + i, (k + 1) * n + (i + 1) % n, k * n + (i + 1) % n]
  ]));
}

function shifted(outline, dx) =
  [
    for (p = outline)
      [p[0] + dx, p[1]]
  ];

seat_roof = [
  [flange_w / 2 - flange_chamfer, flange_top],
  [0, seat_apex],
  [-flange_w / 2 + flange_chamfer, flange_top],
];

mouth_lip_z = slot_bottom + max(0, flange_top - mouth_top);

module front_block(top) {
  taper_top = slot_bottom + slot_middle;
  mouth_z = slot_bottom + min(slot_middle, flange_w / 2 - mouth_x1);
  outline = [
    [ramp_l, 0],
    [flange_w / 2, 0],
    [flange_w / 2, slot_bottom],
    [mouth_x1, mouth_z],
    [mouth_x1, top],
    [ramp_l - slot_middle, top],
    [ramp_l - slot_middle, taper_top],
    [ramp_l, slot_bottom],
  ];
  stack([outline, outline], [-front_split, -track_end], axis = "y");
}

module mouth_lead_in(top) {
  outline = [
    [mouth_top - eps, mouth_lip_z - eps],
    [mouth_top + top - mouth_lip_z, top],
    [mouth_top - eps, top],
  ];
  stack([outline, outline], [mouth_x0 + mouth_chamfer_nub, mouth_x1 - mouth_chamfer_side], axis = "x");
}

// departures = false builds the slot exactly as mitufy's library does
module openconnect_slot(lock = true, excess = 1, departures = true) {
  top = slot_depth + excess;
  taper_top = slot_bottom + slot_middle;
  front_block(top);
  intersection() {
    union() {
      difference() {
        union() {
          stack([deep_outline, deep_outline, neck_outline, neck_outline], [0, slot_bottom, taper_top, top]);
          stack([ramp_outline, ramp_outline, shifted(ramp_outline, -slot_middle), shifted(ramp_outline, -slot_middle)], [0, slot_bottom, taper_top, top]);
          if (departures)
            stack([seat_roof, seat_roof], [0, slot_bottom]);
        }
        if (lock)
          lock_nub();
      }
      stack([mouth_outline, mouth_outline], [slot_bottom, top]);
      if (departures)
        mouth_lead_in(top);
    }
    translate([-oc_pitch, front_split, -1])
      cube([2 * oc_pitch, 2 * oc_pitch, top + 2]);
  }
}

// MARK: Geometry

// Modelled in print orientation: floor on the plate at z = 0, back face in
// y = 0, front toward -y

front_wall_z0 = body_depth - wall_thickness - 2 * eps;
front_wall_z1 = body_depth + 2 * eps;

module corner_disc(r) {
  if (r > 0)
    circle(r = r, $fn = hull_fn);
  else
    square(eps, center = true);
}

// Shared outer silhouette matching openconnect_captive_holder_lid.scad
module body_2d(inset = 0) {
  r_corner = corner_radius - inset;
  hull() {
    for(sx = [-1, 1], y = [-corner_radius, -body_depth + corner_radius])
      translate([sx * (body_width / 2 - corner_radius), y])
        corner_disc(r_corner);
    if (back_width > body_width)
      for(sx = [-1, 1], y = [-corner_radius, -flare_depth + corner_radius])
        translate([sx * (back_width / 2 - corner_radius), y])
          corner_disc(r_corner);
    for(sx = [-1, 1])
      translate([sx * boss_x, boss_y])
        circle(r = boss_r - inset, $fn = hull_fn);
  }
}

module pocket() {
  translate([-inner_width / 2, -back_thickness - inner_depth, floor_thickness])
    cube([inner_width, inner_depth, pocket_height + lid_plug_height + eps]);
}

// Rounds one convex corner of material at c along stack axis z0..z1
module round_corner(c, d, r, z0, z1, axis = "z") {
  n = max(3, ceil(min(90 / $fa, PI * r / 2 / $fs)));
  centre = c + r * d;
  outline = concat([c + [-d[0] * eps, d[1] * r]], [
    for (k = [0:n])
      let (a = 90 * k / n)
        centre - r * [d[0] * cos(a), d[1] * sin(a)]
  ], [c + [d[0] * r, -d[1] * eps], c - eps * d]);
  wound = d[0] * d[1] > 0 ? [
    for (i = [len(outline) - 1:-1:0])
      outline[i]
  ] : outline;
  stack([wound, wound], [z0, z1], axis);
}

// Front opening with square top corners so the lid seals flush across the rim
module front_cut() {
  w = inner_width - 2 * front_side_lip;
  r = front_opening_radius;
  z0 = floor_thickness + front_lip_height;
  n = r > 0 ? arc_steps(r, 90) : 0;
  open_xz = r > 0 ? concat(arc([w / 2 - r, z0 + r], r, -90, 0, n), [
    [w / 2, body_height + eps],
    [-w / 2, body_height + eps]
  ], arc([-w / 2 + r, z0 + r], r, 180, 270, n)) : [
    [-w / 2, z0],
    [w / 2, z0],
    [w / 2, body_height + eps],
    [-w / 2, body_height + eps]
  ];
  stack([open_xz, open_xz], [front_wall_z0, front_wall_z1], axis = "y");
}

// Vertical U-shaped slot through floor and front wall with rounded rear end
module cord_cut() {
  n = arc_steps(cord_slot_width / 2, 180);
  u_xy = concat([
    [cord_left, -body_depth - eps],
    [cord_right, -body_depth - eps]
  ], arc([cord_slot_offset, cord_center_y], cord_slot_width / 2, 0, 180, n));
  stack([u_xy, u_xy], [-eps, body_height + eps]);
  if (front_opening && cord_slot_radius > 0)
    for(side = [-1, 1])
      round_corner([cord_slot_offset + side * cord_slot_width / 2, floor_thickness + front_lip_height], [side, -1], cord_slot_radius, front_wall_z0, front_wall_z1, "y");
}

// Upward-opening heat-set insert bores, screw tip relief, and 45 deg lead-ins
module insert_bores() {
  for(sx = [-1, 1])
    translate([sx * boss_x, boss_y, 0]) {
      translate([0, 0, body_height - bore_total_depth])
        cylinder(d = screw_hole_d, h = bore_total_depth - insert_bore_depth + eps, $fn = 48);
      translate([0, 0, body_height - insert_bore_depth])
        cylinder(d = insert_bore_d, h = insert_bore_depth + eps, $fn = 48);
      if (bore_lead_in > 0)
        translate([0, 0, body_height - bore_lead_in])
          cylinder(d1 = insert_bore_d, d2 = insert_bore_d + 2 * (bore_lead_in + eps), h = bore_lead_in + eps, $fn = 48);
    }
}

module slot_grid() {
  for(i = [0:slot_columns - 1], j = [0:slot_rows - 1]) {
    corner = (i == 0 || i == slot_columns - 1) && (j == 0 || j == slot_rows - 1);
    x = (i - (slot_columns - 1) / 2) * oc_pitch;
    z = body_height / 2 + (j - (slot_rows - 1) / 2) * oc_pitch;
    multmatrix([
      [-1, 0, 0, x],
      [0, 0, 1, -slot_depth],
      [0, 1, 0, z]
    ])
      openconnect_slot(lock = lock_every_slot || corner);
  }
}

difference() {
  linear_extrude(body_height)
    body_2d(0);
  pocket();
  if (front_opening)
    front_cut();
  if (cord_slot)
    cord_cut();
  insert_bores();
  slot_grid();
}
