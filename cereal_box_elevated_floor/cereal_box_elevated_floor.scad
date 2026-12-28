// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// Elevated perforated floor for gradually narrowing 4L cereal boxes
// Accepts TPU foot_with_post feet in six hollow legs and a sliding
// dovetail hygrometer mount at the narrow rear end
// Modeled upside down in print orientation: spool face on the bed

// MARK: Dimensions

// Inside envelope of the cereal box above its bottom corner fillet
box_length = 207; // mm
box_front_width = 78.8; // mm, wide end
box_rear_width = 69.0; // mm, narrow end
front_corner_r = 20; // mm
rear_corner_r = 18; // mm

// Floor elevation and TPU foot_with_post sockets
floor_thickness = 4; // mm
leg_height = 14; // mm, below the floor
leg_socket_d = 8; // mm, matches foot_with_post socket_d
leg_socket_depth = 13; // mm, matches foot_with_post socket_depth
foot_d = 14; // mm, matches foot_with_post foot_d

// Shared depth with cereal_box_hygrometer_mount.scad
hygro_mount_depth = 12; // mm
// (Keep floor_thickness, hygro_mount_depth, and dovetail values identical across both files)

// MARK: Tuning

wall_clearance = 0.5; // mm, per side inside the cereal box
bed_chamfer = 0.8; // mm, 45 deg chamfer on top perimeter

// Hollow legs and stiffening ribs
leg_wall = 2.5; // mm
leg_gusset = 3.5; // mm, 45 deg root flare into the floor
leg_edge_inset = 4.0; // mm, clears the bottom box corner fillet
leg_pair_offset = 56; // mm, front and rear leg pairs from center
socket_lead_in = 0.8; // mm, 45 deg socket entry chamfer
rib_width = 4.0; // mm
rib_height = 5.0; // mm, underside beams linking the legs

// Straight ventilation slots sized to trap loose silica beads
slot_width = 2.0; // mm
slot_bar = 2.4; // mm, solid web between slots
slot_center_spine = 3.0; // mm, center stiffening spine (0 for full-width slots)
slot_rib_margin = 2.5; // mm, keepout from longitudinal ribs
slot_edge_margin = 6.0; // mm, keepout from outer floor edges

// MARK: Dovetail

dovetail_neck_w = 18; // mm, shared with hygrometer mount
dovetail_clearance = 0.25; // mm, shared per-face fit info
mount_front_setback = 3.5; // mm, rear nose to mount front face

$fn = 64;

/* [Hidden] */

// MARK: Derived

// Staggered bury depths prevent coplanar faces in the boolean union
leg_overlap = 0.5; // mm
rib_overlap = 0.3; // mm

plate_length = box_length - 2 * wall_clearance;
plate_front_w = box_front_width - 2 * wall_clearance;
plate_rear_w = box_rear_width - 2 * wall_clearance;
plate_front_r = front_corner_r - wall_clearance;
plate_rear_r = rear_corner_r - wall_clearance;

front_cx = plate_front_w / 2 - plate_front_r;
front_cy = -plate_length / 2 + plate_front_r;
rear_cx = plate_rear_w / 2 - plate_rear_r;
rear_cy = plate_length / 2 - plate_rear_r;

leg_od = leg_socket_d + 2 * leg_wall;
leg_r = leg_od / 2;
leg_gusset_r = leg_r + leg_gusset;
total_height = floor_thickness + leg_height;
socket_roof = total_height - leg_socket_depth;

dovetail_depth = floor_thickness;
dovetail_base_w = dovetail_neck_w + 2 * dovetail_depth;
dovetail_slot_length = mount_front_setback + hygro_mount_depth;
dovetail_stop_y = plate_length / 2 - dovetail_slot_length;

leg_ys = [-leg_pair_offset, 0, leg_pair_offset];
rib_keepout = leg_gusset_r + 1.5;
slot_pitch = slot_width + slot_bar;

function plate_taper_half_w(y) =
  let (t = (y - front_cy) / (rear_cy - front_cy))
    (plate_front_w / 2) * (1 - t) + (plate_rear_w / 2) * t;

function floor_exact_half_w(y) =
  y < front_cy ? front_cx + sqrt(max(0, plate_front_r * plate_front_r - (front_cy - y) * (front_cy - y))) : y > rear_cy ? rear_cx + sqrt(max(0, plate_rear_r * plate_rear_r - (y - rear_cy) * (y - rear_cy))) : plate_taper_half_w(y);

function leg_x(y) =
  plate_taper_half_w(y) - leg_edge_inset - foot_d / 2;

// MARK: Checks

echo(str("floor envelope = ", plate_length, " mm long, ", plate_front_w, " mm front to ", plate_rear_w, " mm rear"));
echo(str("printed height (floor + legs) = ", total_height, " mm"));
echo(str("leg OD = ", leg_od, " mm, socket = ", leg_socket_d, " x ", leg_socket_depth, " mm, solid roof = ", socket_roof, " mm"));
echo(str("leg X centers = front +/-", round(leg_x(-leg_pair_offset) * 100) / 100, ", center +/-", round(leg_x(0) * 100) / 100, ", rear +/-", round(leg_x(leg_pair_offset) * 100) / 100, " mm"));
echo(str("Dovetail joint: neck=", dovetail_neck_w, " mm, depth=", dovetail_depth, " mm, length=", hygro_mount_depth, " mm"));

assert(box_length > 0 && box_front_width > 0 && box_rear_width > 0, "Box dimensions must be positive");
assert(plate_front_w >= plate_rear_w, "Front end must be at least as wide as rear end");
assert(plate_front_r > 0 && 2 * plate_front_r < plate_front_w, "front_corner_r exceeds half of front width");
assert(plate_rear_r > 0 && 2 * plate_rear_r < plate_rear_w, "rear_corner_r exceeds half of rear width");
assert(plate_front_r + plate_rear_r < plate_length, "Corner radii overlap along box length");
assert(wall_clearance >= 0, "wall_clearance cannot be negative");
assert(floor_thickness > 0 && leg_height > 0, "floor_thickness and leg_height must be positive");
assert(bed_chamfer >= 0 && bed_chamfer < floor_thickness, "bed_chamfer must be less than floor_thickness");
assert(leg_socket_d > 0 && leg_socket_depth > 0, "Leg socket dimensions must be positive");
assert(leg_wall >= 1.2, "leg_wall must be at least 1.2 mm for strength");
assert(socket_roof >= 2.0, "socket_roof leaves less than 2 mm solid above the leg bore");
assert(socket_lead_in >= 0 && socket_lead_in < leg_wall && socket_lead_in < leg_socket_depth, "socket_lead_in cuts past leg wall or socket depth");
assert(leg_gusset >= 0 && leg_gusset <= leg_height, "leg_gusset exceeds leg_height");
assert(rib_width > 0 && rib_height >= 0 && rib_height < leg_height, "rib_height must be below leg_height");
assert(foot_d >= leg_od, "foot_d should be at least leg_od so the TPU shoulder supports the leg");
assert(leg_pair_offset > 2 * leg_gusset_r + 2, "leg_pair_offset brings leg gussets too close together");
assert(leg_x(leg_pair_offset) - leg_gusset_r > 2, "Left and right rear leg gussets are too close");
assert(leg_x(-leg_pair_offset) + leg_gusset_r <= plate_taper_half_w(-leg_pair_offset), "Front leg gusset overhangs plate edge");
assert(leg_x(0) + leg_gusset_r <= plate_taper_half_w(0), "Center leg gusset overhangs plate edge");
assert(leg_x(leg_pair_offset) + leg_gusset_r <= plate_taper_half_w(leg_pair_offset), "Rear leg gusset overhangs plate edge");
assert(leg_pair_offset + leg_gusset_r + 2 < dovetail_stop_y, "Rear leg gussets interfere with dovetail stop");
assert(dovetail_neck_w / 2 - 1 > 0, "dovetail_neck_w is too narrow for the cut");
assert(dovetail_clearance >= 0, "dovetail_clearance cannot be negative");
assert(hygro_mount_depth > 0 && mount_front_setback >= 0, "Hygrometer mount depth and setback must be valid");
assert(dovetail_base_w < 2 * rear_cx - 2, "Dovetail base extends outside the flat rear nose");
assert(slot_width > 0 && slot_bar > 0, "slot_width and slot_bar must be positive");
assert(slot_center_spine >= 0, "slot_center_spine cannot be negative");

// MARK: Floor plate

module corner_pillar(r) {
  if (bed_chamfer == 0)
    cylinder(r = r, h = floor_thickness);
  else
    rotate_extrude()
      polygon([
        [0, 0],
        [r - bed_chamfer, 0],
        [r, bed_chamfer],
        [r, floor_thickness],
        [0, floor_thickness],
      ]);
}

module floor_plate() {
  hull() {
    for(sx = [-1, 1]) {
      translate([sx * front_cx, front_cy, 0])
        corner_pillar(plate_front_r);
      translate([sx * rear_cx, rear_cy, 0])
        corner_pillar(plate_rear_r);
    }
  }
}

// MARK: Legs and ribs

module leg_solid(x, y) {
  translate([x, y, 0])
    rotate_extrude()
      if (leg_gusset == 0)
        polygon([
          [0, floor_thickness - leg_overlap],
          [leg_r, floor_thickness - leg_overlap],
          [leg_r, total_height],
          [0, total_height],
        ]);
      else
        polygon([
          [0, floor_thickness - leg_overlap],
          [leg_gusset_r, floor_thickness - leg_overlap],
          [leg_gusset_r, floor_thickness],
          [leg_r, floor_thickness + leg_gusset],
          [leg_r, total_height],
          [0, total_height],
        ]);
}

module leg_socket_cut(x, y) {
  bore_r = leg_socket_d / 2;
  translate([x, y, 0])
    rotate_extrude()
      if (socket_lead_in == 0)
        polygon([
          [0, socket_roof],
          [bore_r, socket_roof],
          [bore_r, total_height + 1],
          [0, total_height + 1],
        ]);
      else
        polygon([
          [0, socket_roof],
          [bore_r, socket_roof],
          [bore_r, total_height - socket_lead_in],
          [bore_r + socket_lead_in + 1, total_height + 1],
          [0, total_height + 1],
        ]);
}

module rib_grid() {
  if (rib_height > 0)
    translate([0, 0, floor_thickness - rib_overlap])
      linear_extrude(rib_height + rib_overlap)
        union() {
          for(sx = [-1, 1])
            hull() {
              translate([sx * leg_x(-leg_pair_offset), -leg_pair_offset])
                circle(d = rib_width);
              translate([sx * leg_x(leg_pair_offset), leg_pair_offset])
                circle(d = rib_width);
            }
          for(y = leg_ys)
            hull() {
              translate([-leg_x(y), y])
                circle(d = rib_width);
              translate([leg_x(y), y])
                circle(d = rib_width);
            }
        }
}

// MARK: Grating

module slot_stadium_2d(x0, x1, y) {
  if (x1 > x0)
    hull() {
      translate([x0, y])
        circle(d = slot_width);
      translate([x1, y])
        circle(d = slot_width);
    }
}

module grating_slots_2d() {
  bays = [
    [-plate_length / 2 + slot_edge_margin + 4, -leg_pair_offset - rib_keepout],
    [-leg_pair_offset + rib_keepout, -rib_keepout],
    [rib_keepout, leg_pair_offset - rib_keepout],
    [leg_pair_offset + rib_keepout, dovetail_stop_y - 3.5],
  ];
  for(bay = bays) {
    span = bay[1] - bay[0] - slot_width;
    if (span >= 0) {
      count = floor(span / slot_pitch) + 1;
      y_center = (bay[0] + bay[1]) / 2;
      y_first = y_center - ((count - 1) * slot_pitch) / 2;
      for(i = [0:count - 1]) {
        y_s = y_first + i * slot_pitch;
        x_max = min(leg_x(y_s) - rib_width / 2 - slot_rib_margin, floor_exact_half_w(y_s) - slot_edge_margin);
        x_outer = x_max - slot_width / 2;
        if (slot_center_spine > 0) {
          x_inner = slot_center_spine / 2 + slot_width / 2;
          slot_stadium_2d(x_inner, x_outer, y_s);
          slot_stadium_2d(-x_outer, -x_inner, y_s);
        } else {
          slot_stadium_2d(-x_outer, x_outer, y_s);
        }
      }
    }
  }
}

module grating_cuts() {
  translate([0, 0, -1])
    linear_extrude(floor_thickness + 2)
      grating_slots_2d();
}

// MARK: Dovetail slot

module dovetail_slot_cut() {
  // Narrow at z=0 and widens at 45 deg upward so slot walls need no supports
  half_bottom = dovetail_neck_w / 2 - 1;
  half_top = dovetail_neck_w / 2 + floor_thickness + 1;
  translate([0, plate_length / 2 + 1, 0])
    rotate([90, 0, 0])
      linear_extrude(dovetail_slot_length + 1)
        polygon([
          [-half_bottom, -1],
          [half_bottom, -1],
          [half_top, floor_thickness + 1],
          [-half_top, floor_thickness + 1],
        ]);
}

// MARK: Assembly

module elevated_floor() {
  difference() {
    union() {
      floor_plate();
      rib_grid();
      for(y = leg_ys)
        for(sx = [-1, 1])
          leg_solid(sx * leg_x(y), y);
    }
    for(y = leg_ys)
      for(sx = [-1, 1])
        leg_socket_cut(sx * leg_x(y), y);
    grating_cuts();
    dovetail_slot_cut();
  }
}

elevated_floor();
