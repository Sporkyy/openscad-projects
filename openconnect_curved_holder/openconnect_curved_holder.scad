// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// SPDX-FileCopyrightText: openConnect slot profile, mitufy, CC BY 4.0,
// for openGrid by David D, CC BY 4.0. See the header below.
// ============================================================
// openConnect curved holder: an open-topped cradle that hangs
// a rounded-corner device on an openGrid board by openConnect
// slots embedded flush in its back.
//
// The inside pocket conforms to the device's lower corner arcs,
// derived from a caliper diagonal across opposite corners. The
// outside follows a concentric arc down to 45 deg from vertical,
// then runs straight at 45 deg to a flat bottom on the build
// plate. Concave inside arcs face upward, so the entire holder
// prints upright without supports.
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
// 4.0. The curved holder body is written from scratch.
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
// - Print as modelled: flat feet on the plate, opening up. No
//   supports.
// - The worst overhang is 45 deg, on the lower outside tangent
//   bevels, bed chamfers, side-window gables, and openConnect
//   slot chamfers, seat roof, and mouth lead-in.
// - Hang it by lining the slots' lower ends up over openConnect
//   connectors on the board, pushing it in, and sliding it down
//   until the locks click.
// ============================================================

// MARK: Dimensions

// Measure the device with calipers
item_width = 93.2; // mm
item_depth = 30.8; // mm
item_height = 93.2; // mm
item_diagonal = 114.7; // mm, across opposite rounded corners
// (Do not add clearance here; tune the knobs below instead)

// MARK: Tuning

// Clearance added to the measured width and depth
width_clearance = 1; // mm
depth_clearance = 1; // mm
// (A pocket prints a little under size, so zero is a press fit)

// How far below the device's top the walls stop
rim_drop = 20; // mm
// (Zero puts the rim level with the top of the device)

// Cord slot from the floor opening out through the front
cord_slot = true;
cord_slot_width = 20; // mm
cord_slot_offset = 0; // mm, toward +x, right seen from the front
cord_slot_radius = 3; // mm, rounds floor and front-lip corners

// Conformal curved front opening, cut from the rim down
front_opening = true;
front_lip = 4; // mm, strip left at sides and bottom curve
front_rim_radius = 3; // mm, rounds top corners of front opening

// Floor opening inside the bottom lip
bottom_opening = true;
bottom_opening_width = 82; // mm, across the plugs
bottom_lip = 6; // mm, ledge from the back and front walls

// Support-free 45 deg gabled side windows
side_opening = true;
side_window_margin = 5; // mm, frame around each window
side_window_radius = 4; // mm, rounds bottom corners of windows

// Walls, corners, and bed-edge chamfer
wall_thickness = 2.5; // mm, sides, front, and behind the slots
floor_thickness = 2.5; // mm, under the pocket flat and curve
corner_radius = 3; // mm, rounds the vertical outside edges
bed_chamfer = 0.8; // mm, 45 deg chamfer on front and back bed edges

// Lock nubs
lock_every_slot = false;
// (False puts locks on the outer corner slots; more hold tighter)

// openConnect slot fit, as mitufy's generator ships it
slot_side_clearance = 0.1; // mm
slot_depth_clearance = 0.1; // mm
slot_bridge_min = 0.8; // mm, thinnest lip at the slot mouth
slot_wall_min = 0.6; // mm, thinnest wall beside the slot mouth
// (Raise the clearances if the slots feel tight)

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

// Device corner radius derived from width, height, and opposite-corner diagonal
diag_radicand = max(0, 2 * (item_diagonal - item_width) * (item_diagonal - item_height));
item_corner_radius = (item_width + item_height - item_diagonal - sqrt(diag_radicand)) / 2;

inner_width = item_width + width_clearance;
inner_depth = item_depth + depth_clearance;
pocket_height = item_height - rim_drop;
pocket_corner_radius = item_corner_radius;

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

// Minimum-width lip at the mouth: the neck is widened until the lip over the
// taper is slot_bridge_min thick at its edge, on the top and on the side away
// from the nub, and slot_wall_min on the nub side
mouth_top_widen = max(0, slot_bridge_min - slot_top);
mouth_side_widen = max(0, slot_bridge_min - slot_top);
mouth_nub_widen = max(0, slot_wall_min - slot_top);

nub_y = flange_top - oc_nub_from_top - slot_side_clearance;

back_thickness = slot_depth + wall_thickness;
body_width = inner_width + 2 * wall_thickness;
body_depth = inner_depth + wall_thickness + back_thickness;
body_height = floor_thickness + pocket_height;

// Lower corner arc centres, shared by inner pocket, outer wall, and front cut
arc_cx = inner_width / 2 - pocket_corner_radius;
arc_cz = floor_thickness + pocket_corner_radius;
outer_arc_r = pocket_corner_radius + wall_thickness;
// Point where the outer arc reaches 45 deg and turns straight to the bed
tangent_x = arc_cx + outer_arc_r / sqrt(2);
tangent_z = arc_cz - outer_arc_r / sqrt(2);
foot_half_x = tangent_x - tangent_z;

// Front opening and cord slot geometry
open_half_x = inner_width / 2 - front_lip;
front_open_r = pocket_corner_radius - front_lip;
floor_hole_half_x = bottom_opening_width / 2;
cord_left = cord_slot_offset - cord_slot_width / 2;
cord_right = cord_slot_offset + cord_slot_width / 2;
wide_cord_slot = bottom_opening && cord_slot && cord_left <= -floor_hole_half_x && cord_right >= floor_hole_half_x;

// Gabled side window span
sw_y0 = -back_thickness - inner_depth + side_window_margin;
sw_y1 = -back_thickness - side_window_margin;
sw_depth = sw_y1 - sw_y0;
sw_cy = (sw_y0 + sw_y1) / 2;
sw_z0 = arc_cz;
sw_z_apex = body_height - side_window_margin;
sw_z_shoulder = sw_z_apex - sw_depth / 2;

// Analytical front-lip fillet center z for side s (-1 left, +1 right)
function cord_fillet_z(s) =
  let (fx = cord_slot_offset + s * (cord_slot_width / 2 + cord_slot_radius), cx_s = s * arc_cx, dx = fx - cx_s)
    s * fx <= arc_cx ? floor_thickness + front_lip - cord_slot_radius : arc_cz - sqrt(max(0, (front_open_r + cord_slot_radius) * (front_open_r + cord_slot_radius) - dx * dx));

// The entry ramp sits below the seat by the slide, and off to the nub side
ramp_x = -(oc_ramp_clearance + slot_middle);
ramp_top = flange_top - oc_slide;

// Ahead of this, every part of the slot is a plain run along y: the track's
// dovetail and the ramp's straight sides, side by side. That stretch is built
// as one extrusion, so the slot's end face belongs to a single solid and the
// pieces behind it never meet in a shared plane there
front_split = seat_bottom - oc_slide;

// The seat roof's apex, where its chamfers meet. See DEPARTURES, above
seat_apex = flange_top - flange_chamfer + flange_w / 2;

// How far one slot's cut reaches from its cell centre
slot_reach_left = oc_ramp_clearance + slot_middle - ramp_x + flange_w / 2;
slot_reach_right = flange_w / 2;
slot_reach_x = max(slot_reach_left, slot_reach_right);
slot_reach_up = seat_apex;
slot_reach_down = -track_end;

$fa = 2;
$fs = 0.25;
eps = 0.01;

// Filter a top-justified candidate grid against the curved and bevelled back wall
max_slot_cols = floor((body_width - 2 * (corner_radius + wall_thickness + slot_reach_x)) / oc_pitch) + 1;
slot_vertical_span = body_height - bed_chamfer - 2 * wall_thickness - slot_reach_up - slot_reach_down;
max_slot_rows = slot_vertical_span >= 0 ? floor(slot_vertical_span / oc_pitch) + 1 : 0;
slot_top_z = body_height - wall_thickness - slot_reach_up;

function slot_point_fits(px, pz) =
  let (ax = abs(px))
    ax <= body_width / 2 - corner_radius - wall_thickness + eps && pz >= bed_chamfer + wall_thickness - eps && pz <= body_height - wall_thickness + eps && (!(ax > arc_cx && pz < arc_cz) || norm([ax - arc_cx, pz - arc_cz]) <= outer_arc_r - wall_thickness + eps) && (!(pz < tangent_z) || ax - pz <= foot_half_x - wall_thickness * sqrt(2) + eps);

function slot_fits(sx, sz) =
  slot_point_fits(sx - slot_reach_x, sz - slot_reach_down) && slot_point_fits(sx + slot_reach_x, sz - slot_reach_down) && slot_point_fits(sx - slot_reach_x, sz + slot_reach_up) && slot_point_fits(sx + slot_reach_x, sz + slot_reach_up);

active_slots = max_slot_cols >= 1 && max_slot_rows >= 1 ? [
  for (i = [0:max_slot_cols - 1], j = [0:max_slot_rows - 1])
    let (sx = (i - (max_slot_cols - 1) / 2) * oc_pitch, sz = slot_top_z - (max_slot_rows - 1 - j) * oc_pitch)
      if (slot_fits(sx, sz))
        [i, j, sx, sz]
] : [];

active_rows = [
  for (s = active_slots)
    s[1]
];
min_active_row = len(active_slots) > 0 ? min(active_rows) : 0;
max_active_row = len(active_slots) > 0 ? max(active_rows) : 0;
bot_row_cols = [
  for (s = active_slots)
    if (s[1] == min_active_row)
      s[0]
];
top_row_cols = [
  for (s = active_slots)
    if (s[1] == max_active_row)
      s[0]
];
min_col_bot = len(bot_row_cols) > 0 ? min(bot_row_cols) : 0;
max_col_bot = len(bot_row_cols) > 0 ? max(bot_row_cols) : 0;
min_col_top = len(top_row_cols) > 0 ? min(top_row_cols) : 0;
max_col_top = len(top_row_cols) > 0 ? max(top_row_cols) : 0;

function is_corner_slot(i, j) =
  (j == min_active_row && (i == min_col_bot || i == max_col_bot)) || (j == max_active_row && (i == min_col_top || i == max_col_top));

// Thinnest point of a rounded outside corner on the diagonal
corner_material = corner_radius <= wall_thickness ? wall_thickness : corner_radius - (corner_radius - wall_thickness) * sqrt(2);

// MARK: Checks

assert(item_width > 0 && item_depth > 0 && item_height > 0, "Device dimensions must be positive");
assert(width_clearance >= 0 && depth_clearance >= 0, "Clearances cannot be negative");
assert(item_diagonal >= max(item_width, item_height) && item_diagonal < sqrt(item_width * item_width + item_height * item_height), "item_diagonal must lie between the longest side and the sharp-corner diagonal");
assert(rim_drop >= 0 && pocket_height > floor_thickness, "rim_drop leaves no pocket");
assert(pocket_corner_radius >= 2, "Derived corner radius must be at least 2 mm");
assert(2 * pocket_corner_radius < inner_width, "Corner radius leaves no flat pocket floor");
assert(pocket_corner_radius < pocket_height, "Corner radius exceeds pocket height");
assert(wall_thickness >= 1.2 && floor_thickness >= 1.2, "Walls under 1.2 mm are three lines or fewer");
assert(corner_material >= 1.2, "corner_radius thins the outside corners below 1.2 mm");
assert(corner_radius >= 0 && 2 * corner_radius < body_width && 2 * corner_radius < body_depth, "corner_radius must be non-negative and fit inside the body");
assert(bed_chamfer >= 0 && bed_chamfer <= min(wall_thickness, floor_thickness) / 2, "bed_chamfer must be non-negative and at most half the thinner wall or floor");
assert(tangent_z > bed_chamfer, "Lower 45 deg tangent meets bed inside bed_chamfer");

assert(!front_opening || (front_lip > 0 && front_lip < pocket_corner_radius), "front_lip must stay positive and inside pocket_corner_radius");
assert(!front_opening || (front_rim_radius >= 0 && front_rim_radius <= front_lip && front_rim_radius <= body_height - arc_cz), "front_rim_radius overruns the front side strip");

assert(!cord_slot || bottom_opening, "cord_slot requires bottom_opening");
assert(!bottom_opening || (bottom_lip > 0 && 2 * bottom_lip < inner_depth), "bottom_lip leaves no floor opening depth");
assert(!bottom_opening || (bottom_opening_width > 0 && bottom_opening_width <= inner_width - 2 * max(wall_thickness, 4)), "bottom_opening_width cuts too close to the side walls");
assert(!bottom_opening || cord_slot_radius >= 0, "cord_slot_radius cannot be negative");
assert(!bottom_opening || wide_cord_slot || (floor_hole_half_x > 0 && cord_slot_radius <= min(floor_hole_half_x, (inner_depth - 2 * bottom_lip) / 2)), "floor opening is too narrow for cord_slot_radius");
assert(!cord_slot || (cord_slot_width > 0 && abs(cord_slot_offset) + cord_slot_width / 2 <= foot_half_x - max(wall_thickness, 4)), "cord_slot cuts too close to the outer bed feet");
assert(!cord_slot || !wide_cord_slot || (2 * cord_slot_radius < cord_slot_width && cord_slot_radius <= inner_depth - bottom_lip), "cord_slot_radius overruns the wide cord slot");
assert(!cord_slot || wide_cord_slot || cord_slot_radius <= bottom_lip, "cord_slot_radius runs past the front floor ledge");
assert(!cord_slot || wide_cord_slot || (cord_left >= -floor_hole_half_x + cord_slot_radius && cord_right <= floor_hole_half_x - cord_slot_radius), "narrow cord_slot misses the flat edge of the floor hole");
assert(!cord_slot || !front_opening || cord_slot_radius == 0 || (abs(cord_slot_offset + (cord_slot_width / 2 + cord_slot_radius) - arc_cx) < front_open_r + cord_slot_radius && abs(cord_slot_offset - (cord_slot_width / 2 + cord_slot_radius) + arc_cx) < front_open_r + cord_slot_radius), "cord_slot fillet misses the front opening curve");
assert(!cord_slot || !front_opening || cord_slot_radius == 0 || (cord_fillet_z(1) > bed_chamfer && cord_fillet_z(-1) > bed_chamfer), "cord_slot fillet runs into bed_chamfer");

assert(!side_opening || side_window_margin >= max(wall_thickness, corner_radius), "side_window_margin cuts into walls or vertical corner rounds");
assert(!side_opening || (side_window_radius >= 0 && sw_depth > 2 * side_window_radius), "side window depth is too narrow for side_window_radius");
assert(!side_opening || sw_z_shoulder > sw_z0 + side_window_radius, "side window gable leaves no straight side height");

assert(len(active_slots) >= 1, "Back wall has no room for a single openConnect slot");
assert(track_end < front_split && front_split < ramp_top - flange_chamfer, "Front of the slot is no longer a plain run");
assert(flange_w / 2 - flange_chamfer - oc_ramp_peak > 0, "Ramp peak overruns its own top");

echo(str("Corner radius: ", item_corner_radius, " mm (from ", item_diagonal, " mm diagonal)"));
echo(str("Pocket: ", inner_width, " x ", inner_depth, " x ", pocket_height, " mm (W x D x H)"));
echo(str("Body: ", body_width, " x ", body_depth, " x ", body_height, " mm (W x D x H)"));
echo(str("Back wall: ", back_thickness, " mm, slot depth ", slot_depth, " mm"));
echo(str("Outer lower arc: r = ", outer_arc_r, " mm, 45 deg tangent at z = ", tangent_z, " mm, flat foot span ", 2 * foot_half_x, " mm"));
echo(str("Slots: ", len(active_slots), " active (", max_slot_cols, " x ", max_slot_rows, " candidate grid) on ", oc_pitch, " mm pitch, locks on ", lock_every_slot ? "every slot" : "the corners"));
echo(str("Floor opening: ", !bottom_opening ? "none" : wide_cord_slot ? str("open front slot ", cord_slot_width, " mm wide, ", bottom_lip, " mm back ledge") : str(bottom_opening_width, " x ", inner_depth - 2 * bottom_lip, " mm inside a ", bottom_lip, " mm lip")));
echo(str("Cord slot: ", cord_slot ? str(cord_slot_width, " mm wide, ", cord_slot_offset, " mm off centre, ", cord_slot_radius, " mm corners") : "none"));
echo(str("Side windows: ", side_opening ? str(sw_depth, " mm deep, z ", sw_z0, " to ", sw_z_apex, " mm (shoulder ", sw_z_shoulder, " mm)") : "none"));
echo(str("Thinnest outside corner: ", corner_material, " mm"));

// MARK: openConnect slot

// Built in slot coordinates: x across, y the direction the head slides into
// its seat (up, on the holder), z out of the wall. z = 0 is the floor of the
// slot and z = slot_depth is the back face; excess carries the cut past it

function top_chamfered(x0, x1, y0, y1, cl, cr) =
  [
    [x0, y0],
    [x1, y0],
    [x1, y1 - cr],
    [x1 - cr, y1],
    [x0 + cl, y1],
    [x0, y1 - cl]
  ];

// The mouth's widened outline, by its edges
mouth_x0 = -neck_w / 2 - mouth_nub_widen;
mouth_x1 = neck_w / 2 + mouth_side_widen;
mouth_top = neck_top + mouth_top_widen;
mouth_chamfer_nub = neck_chamfer + mouth_top_widen + mouth_nub_widen;
mouth_chamfer_side = neck_chamfer + mouth_top_widen + mouth_side_widen;

// The flange, neck and mouth outlines, each running the whole track
deep_outline = top_chamfered(-flange_w / 2, flange_w / 2, track_end, flange_top, flange_chamfer, flange_chamfer);
neck_outline = top_chamfered(-neck_w / 2, neck_w / 2, track_end, neck_top, neck_chamfer, neck_chamfer);
mouth_outline = top_chamfered(mouth_x0, mouth_x1, track_end, mouth_top, mouth_chamfer_nub, mouth_chamfer_side);

// The entry ramp, built corner by corner so vertices match the rest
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

// One arc of n segments, centre c, radius r, from angle a0 to a1
function arc(c, r, a0, a1, n = 8) =
  [
    for (k = [0:n])
      let (a = a0 + (a1 - a0) * k / n)
        c + r * [cos(a), sin(a)]
  ];

function arc_steps(r, span) =
  max(4, ceil(min(abs(span) / $fa, PI * r * abs(span) / 180 / $fs)));

// The lock nub's outline, u along the wall and v out from it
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

// One solid through a stack of outlines, outline k at height zs[k] along axis
// axis "y" lays the outline in x and z and stacks along -y; "x" lays it in y
// and z and stacks along x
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

// Pointed seat roof replacing the library's flat top ceiling
seat_roof = [
  [flange_w / 2 - flange_chamfer, flange_top],
  [0, seat_apex],
  [-flange_w / 2 + flange_chamfer, flange_top],
];

// Depth where the mouth's flat top takes over from the taper above the seat
mouth_lip_z = slot_bottom + max(0, flange_top - mouth_top);

// Everything ahead of front_split as one extrusion so one solid owns the end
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

// 45 deg cut along the top of the mouth between the chamfers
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

// Modelled in print orientation: flat feet at z = 0, back face in y = 0,
// front toward -y

front_wall_z0 = body_depth - wall_thickness - 2 * eps;
front_wall_z1 = body_depth + 2 * eps;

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

// Outer shell with concentric lower arcs meeting 45 deg tangents at the bed
module body_shell() {
  n_arc = arc_steps(outer_arc_r, 45);
  outer_xz = concat([
    [-foot_half_x, 0],
    [foot_half_x, 0]
  ], arc([arc_cx, arc_cz], outer_arc_r, -45, 0, n_arc), [
    [body_width / 2, body_height],
    [-body_width / 2, body_height]
  ], arc([-arc_cx, arc_cz], outer_arc_r, 180, 225, n_arc));
  difference() {
    stack([outer_xz, outer_xz], [0, body_depth], axis = "y");
    if (corner_radius > 0) {
      for(sx = [-1, 1]) {
        round_corner([sx * body_width / 2, 0], [-sx, -1], corner_radius, -eps, body_height + eps);
        round_corner([sx * body_width / 2, -body_depth], [-sx, 1], corner_radius, -eps, body_height + eps);
      }
    }
    if (bed_chamfer > 0) {
      chamfer_back_yz = [
        [-bed_chamfer - eps, -eps],
        [eps, -eps],
        [eps, bed_chamfer + eps]
      ];
      chamfer_front_yz = [
        [-body_depth - eps, -eps],
        [-body_depth + bed_chamfer + eps, -eps],
        [-body_depth - eps, bed_chamfer + eps]
      ];
      stack([chamfer_back_yz, chamfer_back_yz], [-body_width / 2 - eps, body_width / 2 + eps], axis = "x");
      stack([chamfer_front_yz, chamfer_front_yz], [-body_width / 2 - eps, body_width / 2 + eps], axis = "x");
    }
  }
}

// Inside cavity matching the device's rounded lower corners
module pocket() {
  n_arc = arc_steps(pocket_corner_radius, 90);
  pocket_xz = concat(arc([arc_cx, arc_cz], pocket_corner_radius, -90, 0, n_arc), [
    [inner_width / 2, body_height + eps],
    [-inner_width / 2, body_height + eps]
  ], arc([-arc_cx, arc_cz], pocket_corner_radius, 180, 270, n_arc));
  stack([pocket_xz, pocket_xz], [back_thickness, back_thickness + inner_depth], axis = "y");
}

// Concentric curved front opening with rounded top corners
module front_cut() {
  n_arc = arc_steps(front_open_r, 90);
  open_xz = concat(arc([arc_cx, arc_cz], front_open_r, -90, 0, n_arc), [
    [open_half_x, body_height + eps],
    [-open_half_x, body_height + eps]
  ], arc([-arc_cx, arc_cz], front_open_r, 180, 270, n_arc));
  stack([open_xz, open_xz], [front_wall_z0, front_wall_z1], axis = "y");
  if (front_rim_radius > 0)
    for(side = [-1, 1])
      round_corner([side * open_half_x, body_height], [side, -1], front_rim_radius, front_wall_z0, front_wall_z1, "y");
}

// Analytical tangent fillet where a cord-slot side meets the front opening
// Extends 0.2 mm into the front opening so arc chords leave no slivers
module front_lip_fillet(s) {
  edge_x = cord_slot_offset + s * cord_slot_width / 2;
  r = cord_slot_radius;
  fx = edge_x + s * r;
  fz = cord_fillet_z(s);
  on_flat = s * fx <= arc_cx;
  cx_s = s * arc_cx;
  a_tan = on_flat ? 90 : atan2(arc_cz - fz, cx_s - fx);
  tx_f = fx + r * cos(a_tan);
  tz_f = fz + r * sin(a_tan);
  ux = on_flat ? 0 : (cx_s - fx) / (front_open_r + r);
  uz = on_flat ? 1 : (arc_cz - fz) / (front_open_r + r);
  in_pad = 0.2;
  n = arc_steps(r, on_flat ? 90 : abs((s == 1 ? 180 : 0) - a_tan));
  outline = s == 1 ? concat([
    [edge_x - eps, tz_f + in_pad],
    [edge_x - eps, fz]
  ], arc([fx, fz], r, 180, a_tan, n), [
    [tx_f + in_pad * ux, tz_f + in_pad * uz]
  ]) : concat([
    [tx_f + in_pad * ux, tz_f + in_pad * uz]
  ], arc([fx, fz], r, a_tan, 0, n), [
    [edge_x + eps, fz],
    [edge_x + eps, tz_f + in_pad]
  ]);
  stack([outline, outline], [front_wall_z0, front_wall_z1], axis = "y");
}

// Floor hole, U-shaped wide slot, or narrow cord channel with rounded corners
module bottom_and_cord_cut() {
  y_rear = -back_thickness - bottom_lip;
  hole_front = -back_thickness - inner_depth + bottom_lip;
  if (wide_cord_slot) {
    n = cord_slot_radius > 0 ? arc_steps(cord_slot_radius, 90) : 0;
    u_xy = cord_slot_radius > 0 ? concat([
      [cord_left, -body_depth - eps],
      [cord_right, -body_depth - eps]
    ], arc([cord_right - cord_slot_radius, y_rear - cord_slot_radius], cord_slot_radius, 0, 90, n), arc([cord_left + cord_slot_radius, y_rear - cord_slot_radius], cord_slot_radius, 90, 180, n)) : [
      [cord_left, -body_depth - eps],
      [cord_right, -body_depth - eps],
      [cord_right, y_rear],
      [cord_left, y_rear]
    ];
    stack([u_xy, u_xy], [-eps, body_height + eps]);
  } else {
    n = cord_slot_radius > 0 ? arc_steps(cord_slot_radius, 90) : 0;
    hole_xy = cord_slot_radius > 0 ? concat(arc([floor_hole_half_x - cord_slot_radius, hole_front + cord_slot_radius], cord_slot_radius, 270, 360, n), arc([floor_hole_half_x - cord_slot_radius, y_rear - cord_slot_radius], cord_slot_radius, 0, 90, n), arc([-floor_hole_half_x + cord_slot_radius, y_rear - cord_slot_radius], cord_slot_radius, 90, 180, n), arc([-floor_hole_half_x + cord_slot_radius, hole_front + cord_slot_radius], cord_slot_radius, 180, 270, n)) : [
      [-floor_hole_half_x, hole_front],
      [floor_hole_half_x, hole_front],
      [floor_hole_half_x, y_rear],
      [-floor_hole_half_x, y_rear]
    ];
    stack([hole_xy, hole_xy], [-eps, arc_cz]);
    if (cord_slot) {
      translate([cord_left, -body_depth - eps, -eps])
        cube([cord_slot_width, hole_front + body_depth + 2 * eps, body_height + 2 * eps]);
      if (cord_slot_radius > 0)
        for(side = [-1, 1]) {
          edge = cord_slot_offset + side * cord_slot_width / 2;
          round_corner([edge, hole_front], [side, -1], cord_slot_radius, -eps, arc_cz);
        }
    }
  }
  if (cord_slot && front_opening && cord_slot_radius > 0)
    for(s = [-1, 1])
      front_lip_fillet(s);
}

// 45 deg peaked window through both side walls, flat sill at arc_cz
module side_windows() {
  r = side_window_radius;
  n = r > 0 ? arc_steps(r, 90) : 0;
  win_yz = r > 0 ? concat(arc([sw_y0 + r, sw_z0 + r], r, 180, 270, n), arc([sw_y1 - r, sw_z0 + r], r, 270, 360, n), [
    [sw_y1, sw_z_shoulder],
    [sw_cy, sw_z_apex],
    [sw_y0, sw_z_shoulder]
  ]) : [
    [sw_y0, sw_z0],
    [sw_y1, sw_z0],
    [sw_y1, sw_z_shoulder],
    [sw_cy, sw_z_apex],
    [sw_y0, sw_z_shoulder]
  ];
  stack([win_yz, win_yz], [-body_width / 2 - eps, body_width / 2 + eps], axis = "x");
}

// Active slots mapped onto y = 0 so slot y runs up and slot z runs out
module slot_grid() {
  for(s = active_slots) {
    i = s[0];
    j = s[1];
    x = s[2];
    z = s[3];
    multmatrix([
      [-1, 0, 0, x],
      [0, 0, 1, -slot_depth],
      [0, 1, 0, z]
    ])
      openconnect_slot(lock = lock_every_slot || is_corner_slot(i, j));
  }
}

difference() {
  body_shell();
  pocket();
  if (front_opening)
    front_cut();
  if (bottom_opening)
    bottom_and_cord_cut();
  if (side_opening)
    side_windows();
  slot_grid();
}
