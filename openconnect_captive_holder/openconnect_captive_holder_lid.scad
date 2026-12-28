// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// ============================================================
// openConnect captive holder lid: top cap for
// openconnect_captive_holder.scad with a shallow registration
// plug and two flush 90 deg flat-head screw countersinks.
//
// Keep the shared Dimensions, Tuning, and Hardware values
// matched with openconnect_captive_holder.scad so the outer
// profile, plug, and screw holes align.
//
// PRINT NOTES:
// - Print as modelled: top face on the plate at z = 0, plug
//   facing upward, no supports.
// - The worst overhang is 45 deg, on the countersinks and the
//   top-edge chamfer.
// ============================================================

// MARK: Dimensions

// Measure the device with calipers (match body source)
item_width = 30.5; // mm
item_depth = 13.4; // mm
item_height = 38.2; // mm
// (Do not add clearance here; tune the knobs below instead)

// MARK: Tuning

// Clearance added to the measured width, depth, and height
width_clearance = 1; // mm
depth_clearance = 1; // mm
height_clearance = 0.4; // mm

// Walls and outer corner rounding
wall_thickness = 2; // mm, sides, front, and behind the slots
floor_thickness = 2; // mm
corner_radius = 3; // mm, rounds the vertical outside edges

// Flare the back for at least two side-by-side connectors
flare_for_two_connectors = true;

// Matching lid interface (match body source)
lid_thickness = 3.5; // mm
lid_plug_height = 1.6; // mm, seats inside the pocket top
lid_plug_clearance = 0.25; // mm, per side around the plug
lid_chamfer = 0.6; // mm, 45 deg chamfer on lid top edge

// openConnect slot fit, as mitufy's generator ships it
slot_side_clearance = 0.1; // mm
slot_depth_clearance = 0.1; // mm

// MARK: Hardware

// Heat-set insert and flat-head screw dimensions (match body source)
insert_od = 4.6; // mm, measured outside diameter of insert
insert_length = 5; // mm
insert_interference = 0.5; // mm, subtracted from insert_od
insert_wall_min = 2; // mm, solid plastic around the insert bore
screw_relief_depth = 3; // mm, extra depth below insert for screw tip
screw_d = 3; // mm, nominal screw thread diameter
screw_head_d = 6; // mm, flat-head countersink diameter
screw_clearance = 0.4; // mm
screw_head_clearance = 0.4; // mm
countersink_recess = 0.2; // mm, seats head slightly below lid face

// MARK: openConnect

/* [Hidden] */

// Minimal openConnect constants needed to match body width and boss layout
oc_pitch = 28;
oc_head_bottom = 0.6;
oc_head_middle = 1.4;
oc_head_top = 0.6;
oc_head_width = 17;
oc_head_height = 10.6;
oc_head_chamfer = 4;
oc_head_offset = 0.4;
oc_slide = 10.6;
oc_ramp_clearance = 0.8;

// MARK: Derived

t22 = tan(22.5);

inner_width = item_width + width_clearance;
inner_depth = item_depth + depth_clearance;
pocket_height = item_height + height_clearance;

slot_bottom = oc_head_bottom + slot_side_clearance * t22 + slot_depth_clearance;
slot_middle = oc_head_middle;
slot_top = oc_head_top - slot_side_clearance * t22;
slot_depth = slot_bottom + slot_middle + slot_top;

flange_w = oc_head_width + 2 * slot_side_clearance;
flange_h = oc_head_height + 2 * slot_side_clearance;
flange_chamfer = oc_head_chamfer + slot_side_clearance * (1 - t22);
flange_top = flange_w / 2 + oc_head_offset;
seat_bottom = flange_top - flange_h;
track_end = seat_bottom - oc_slide - oc_ramp_clearance;
ramp_x = -(oc_ramp_clearance + slot_middle);
seat_apex = flange_top - flange_chamfer + flange_w / 2;

slot_reach_left = oc_ramp_clearance + slot_middle - ramp_x + flange_w / 2;
slot_reach_right = flange_w / 2;

back_thickness = slot_depth + wall_thickness;
body_width = inner_width + 2 * wall_thickness;
body_depth = inner_depth + wall_thickness + back_thickness;

slot_side_margin = corner_radius + wall_thickness + max(slot_reach_left, slot_reach_right);
body_slot_columns = floor((body_width - 2 * slot_side_margin) / oc_pitch) + 1;
slot_columns = flare_for_two_connectors ? max(2, body_slot_columns) : body_slot_columns;
back_width = flare_for_two_connectors ? max(body_width, oc_pitch + 2 * slot_side_margin) : body_width;
flare_depth = min(body_depth, max(back_thickness, 2 * corner_radius + wall_thickness));

// Heat-set insert bores and countersink envelope (identical to body source)
insert_bore_d = insert_od - insert_interference;
insert_bore_depth = insert_length + 0.5;
bore_total_depth = insert_bore_depth + screw_relief_depth;
screw_hole_d = screw_d + screw_clearance;
countersink_d = screw_head_d + screw_head_clearance;
countersink_depth = (countersink_d - screw_hole_d) / 2;
barrel_height = lid_thickness - countersink_recess - countersink_depth;

boss_r = max(insert_bore_d / 2 + insert_wall_min, countersink_d / 2 + 1.5);
boss_x = inner_width / 2 + boss_r;
boss_y = -(slot_depth + boss_r + 0.5);

// Underside registration plug
plug_w = inner_width - 2 * lid_plug_clearance;
plug_d = inner_depth - 2 * lid_plug_clearance;
plug_y = -back_thickness - inner_depth / 2;
plug_corner_r = 0.8;
plug_chamfer = min(0.5, lid_plug_height / 2);

// Recommended flat-head screw lengths (measured overall)
screw_len_min = ceil(lid_thickness + insert_length * 0.6);
screw_len_max = floor(lid_thickness + bore_total_depth - 0.5);

eps = 0.01;
hull_fn = 36; // Fixed circle segments so bevel facets stay at 45 deg

// MARK: Checks

assert(item_width > 0 && item_depth > 0 && item_height > 0, "Device dimensions must be positive");
assert(width_clearance >= 0 && depth_clearance >= 0 && height_clearance >= 0, "Clearances cannot be negative");
assert(wall_thickness >= 1.2 && floor_thickness >= 1.2, "Walls under 1.2 mm are three lines or fewer");
assert(corner_radius >= 0 && 2 * corner_radius < body_width && 2 * corner_radius < body_depth, "corner_radius must fit inside the body");
assert(lid_chamfer >= 0 && lid_chamfer < min(corner_radius, boss_r) && lid_chamfer < lid_thickness, "lid_chamfer must fit inside corners, bosses, and lid_thickness");
assert(countersink_d > screw_hole_d, "countersink_d must exceed screw_hole_d");
assert(countersink_recess >= 0 && barrel_height >= 1.2, "lid_thickness leaves less than 1.2 mm barrel under screw head");
assert(lid_plug_height >= 0, "lid_plug_height cannot be negative");
assert(lid_plug_height == 0 || (plug_w > 2 * plug_corner_r && plug_d > 2 * plug_corner_r), "Registration plug is too small for its corner radius");
assert(boss_x - boss_r >= inner_width / 2 - eps, "Boss overlaps pocket interior");

echo(str("Lid: ", back_width, " x ", body_depth, " x ", lid_thickness, " mm (W x D x H)"));
echo(str("Boss centres: x = +/-", boss_x, " mm, y = ", boss_y, " mm, insert bore ", insert_bore_d, " x ", insert_bore_depth, " mm (total ", bore_total_depth, " mm)"));
echo(str("Plug: ", lid_plug_height > 0 ? str(plug_w, " x ", plug_d, " x ", lid_plug_height, " mm") : "none"));
echo(str("Countersink: ", countersink_d, " mm dia, ", countersink_depth, " mm cone + ", countersink_recess, " mm recess, ", barrel_height, " mm barrel"));
echo(str("Screw length range: ", screw_len_min, " to ", screw_len_max, " mm overall flat-head M", screw_d));

// MARK: Geometry

// Modelled top-face-down at z = 0, back edge in y = 0, front toward -y

module corner_disc(r) {
  if (r > 0)
    circle(r = r, $fn = hull_fn);
  else
    square(eps, center = true);
}

// Shared outer silhouette matching openconnect_captive_holder.scad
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

// Bevel rises lid_chamfer over run lid_chamfer for exact 45 deg facets
module lid_plate() {
  if (lid_chamfer > 0)
    hull() {
      linear_extrude(eps)
        body_2d(lid_chamfer);
      translate([0, 0, lid_chamfer + eps])
        linear_extrude(lid_thickness - lid_chamfer - eps)
          body_2d(0);
    }
  else
    linear_extrude(lid_thickness)
      body_2d(0);
}

module plug_2d(inset = 0) {
  r = plug_corner_r - inset;
  hull()
    for(sx = [-1, 1], sy = [-1, 1])
      translate([sx * (plug_w / 2 - plug_corner_r), plug_y + sy * (plug_d / 2 - plug_corner_r)])
        corner_disc(r);
}

module registration_plug() {
  translate([0, 0, lid_thickness - eps]) {
    if (plug_chamfer > 0)
      hull() {
        linear_extrude(eps)
          plug_2d(0);
        translate([0, 0, lid_plug_height - plug_chamfer])
          linear_extrude(eps)
            plug_2d(0);
        translate([0, 0, lid_plug_height])
          linear_extrude(eps)
            plug_2d(plug_chamfer);
      }
    else
      linear_extrude(lid_plug_height + eps)
        plug_2d(0);
  }
}

// 90 deg flat-head countersinks (45 deg cone from vertical)
module countersinks() {
  for(sx = [-1, 1])
    translate([sx * boss_x, boss_y, 0]) {
      if (countersink_recess > 0)
        translate([0, 0, -eps])
          cylinder(d = countersink_d, h = countersink_recess + 2 * eps, $fn = 48);
      translate([0, 0, countersink_recess])
        cylinder(d1 = countersink_d + 2 * eps, d2 = screw_hole_d, h = countersink_depth + eps, $fn = 48);
      translate([0, 0, countersink_recess + countersink_depth - eps])
        cylinder(d = screw_hole_d, h = barrel_height + 2 * eps, $fn = 48);
    }
}

difference() {
  union() {
    lid_plate();
    if (lid_plug_height > 0)
      registration_plug();
  }
  countersinks();
}
