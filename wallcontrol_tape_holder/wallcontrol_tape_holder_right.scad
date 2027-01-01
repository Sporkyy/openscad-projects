// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// ============================================================
// Wall Control tape holder (right bracket)
//
// Mirror-image mate to wallcontrol_tape_holder_left.scad for
// the right end of the dowel span. Monolithic flat-printed
// bracket engaging two vertically stacked Wall Control slots
// (50.8 mm pitch) with continuous XY perimeters and blind
// sockets that capture dowel ends without separate end caps;
// set captured_ends = false for plain through-holes.
//
// Hook profile is original clean-room CC BY 4.0 geometry built
// from physical 20-gauge steel panel dimensions (see
// WALLCONTROL.md). Print flat as exported, hooks on the build
// plate at z = 0, sockets opening upward. No supports needed;
// worst overhang is 45 deg at the bed chamfer.
// ============================================================

// MARK: Dimensions

// Measure the wooden dowel at its widest with calipers (1/2 in nominal is 12.7 mm)
dowel_d = 12.7; // mm
dowel_count = 4; // Dowels along the curved cradle
cradle_inner_d = 100; // mm, clear inside diameter for tape rolls
captured_ends = true; // Blind sockets capture dowel ends with no separate end caps

// MARK: Tuning

// Dowel socket fit and wall meat
dowel_clearance = 0.3; // mm, added to dowel_d for the bore
socket_depth = 12; // mm, dowel engagement depth into each bracket
end_wall = 3; // mm, solid outer cap wall when captured_ends is true
dowel_wall = 5; // mm, minimum ring of plastic around each dowel

// Bracket structure
backplate_thickness = 7; // mm, vertical spine behind the cradle
strut_width = 9; // mm, lower truss strut tying the lower hook into the cradle
truss_cutout = true; // Lightening window inside the lower brace

// Wall Control panel fit (tune for painted vs galvanized panels)
hook_thickness = 2.1; // mm, blade thickness entering the vertical steel slot
panel_gap = 1.5; // mm, pocket behind the backplate for 20-ga painted steel

// Edges and fillets
bed_chamfer = 0.8; // mm, 45 deg chamfer on the build-plate perimeter
top_radius = 1.2; // mm, smooth rounded top perimeter
socket_lead_in = 0.8; // mm, 45 deg funnel at each socket mouth
shoulder_radius = 8; // mm, upper transition from backplate to cradle arc
truss_corner_radius = 4; // mm, corner fillet inside the truss cutout

/* [Hidden] */

// MARK: Wall Control Interface

// Clean-room 2-row vertical Wall Control hook profile (see WALLCONTROL.md)
wc_slot_pitch_x = 25.4; // 1 in horizontal column spacing
wc_slot_pitch_y = 50.8; // 2 in vertical slot-row spacing
wc_slot_height = 25.4; // 1 in nominal vertical slot opening
hook_depth = 8.5; // Depth behind steel face (clears 3/4 in wall standoff)
hook_drop = 3.0; // Locking catch drop below each slot bottom
hook_neck_h = 20.0; // Neck height inside slot (23.0 mm pass-through with drop)
upper_ear_h = 6.5; // Upper locking overlap behind steel above top slot
upper_gap = panel_gap + 0.3; // Extra tilt-in room on upper ear pocket
upper_throat_extra = 0.8; // Sloped entry throat clearing painted slots
backplate_bottom_y = -2.0; // Extends 2 mm below lower slot bottom for bearing
backplate_top_y = wc_slot_pitch_y + wc_slot_height - 2.0; // 74.2 mm
hook_embed = 2.0; // Buries hook roots inside the backplate spine

// MARK: Derived

arc_start_deg = -145;
arc_end_deg = -55;

bore_d = dowel_d + dowel_clearance;
arm_thickness = captured_ends ? end_wall + socket_depth : socket_depth;
tip_r = bore_d / 2 + dowel_wall;
dowel_arc_r = cradle_inner_d / 2 + bore_d / 2;
arm_inner_r = dowel_arc_r - tip_r;
arm_outer_r = dowel_arc_r + tip_r;
dowel_step_deg = (arc_end_deg - arc_start_deg) / (dowel_count - 1);
dowel_chord = 2 * dowel_arc_r * sin(dowel_step_deg / 2);

dowel1_x = backplate_thickness + tip_r;
arc_cx = dowel1_x - dowel_arc_r * cos(arc_start_deg);
arc_cy = arm_outer_r + backplate_bottom_y;

sh_cy = backplate_top_y - shoulder_radius;
sh_dist = arm_inner_r + shoulder_radius;
sh_dx_sq = sh_dist * sh_dist - (sh_cy - arc_cy) * (sh_cy - arc_cy);
sh_cx = sh_dx_sq > 0 ? arc_cx - sqrt(sh_dx_sq) : -1;
join_deg_raw = atan2(sh_cy - arc_cy, sh_cx - arc_cx);
join_deg_arc = join_deg_raw > 0 ? join_deg_raw - 360 : join_deg_raw;
join_deg_sh = atan2(arc_cy - sh_cy, arc_cx - sh_cx);

dowel_centers = [
  for (i = [0:dowel_count - 1])
    let (a = arc_start_deg + i * dowel_step_deg)
      [arc_cx + dowel_arc_r * cos(a), arc_cy + dowel_arc_r * sin(a)]
];

// Worst-case truss cutout check at maximum edge outset
eps = 0.01;
max_truss_out = max(bed_chamfer, top_radius) + eps;
tr_x0 = backplate_thickness - max_truss_out;
tr_y0 = backplate_bottom_y + strut_width - max_truss_out;
tr_r_arc = arm_outer_r - max_truss_out;
tr_rc = truss_corner_radius + max_truss_out;
tr_c1_x = tr_x0 + tr_rc;
tr_c1_y = tr_y0 + tr_rc;
tr_c2_dx_sq = (tr_r_arc + tr_rc) * (tr_r_arc + tr_rc) - (tr_c1_y - arc_cy) * (tr_c1_y - arc_cy);
tr_c3_dy_sq = (tr_r_arc + tr_rc) * (tr_r_arc + tr_rc) - (tr_c1_x - arc_cx) * (tr_c1_x - arc_cx);
tr_c2_x = tr_c2_dx_sq > 0 ? arc_cx - sqrt(tr_c2_dx_sq) : -1;
tr_c3_y = tr_c3_dy_sq > 0 ? arc_cy - sqrt(tr_c3_dy_sq) : -1;

// Deduction from an N-inch Wall Control slot span to the blind socket floors
dowel_cut_deduction = 2 * (end_wall - hook_thickness / 2);
front_reach = dowel_centers[dowel_count - 1][0] + tip_r;

$fn = 96;
top_round_steps = 6;

// MARK: Checks

assert(dowel_d > 0 && bore_d > 0, "dowel_d and bore_d must be positive");
assert(dowel_count >= 2 && dowel_count == floor(dowel_count), "dowel_count must be an integer of at least 2");
assert(cradle_inner_d >= 40, "cradle_inner_d is too small for tape rolls");
assert(socket_depth >= 6, "Keep socket_depth at least 6 mm for dowel grip");
assert(!captured_ends || end_wall >= hook_thickness, "Keep end_wall at least as thick as hook_thickness when captured_ends is enabled");
assert(dowel_wall >= 3, "Keep dowel_wall at least 3 mm around each dowel");
assert(backplate_thickness >= 5, "Keep backplate_thickness at least 5 mm");
assert(strut_width >= 5, "Keep strut_width at least 5 mm");
assert(hook_thickness >= 1.4 && hook_thickness <= 2.35, "Keep hook_thickness within Wall Control slot width limits");
assert(panel_gap >= 1.1 && panel_gap <= 2.5, "panel_gap outside 20-gauge Wall Control sheet thickness range");
assert(bed_chamfer >= 0 && top_radius >= 0, "Edge chamfers and radii cannot be negative");
assert(bed_chamfer + top_radius < arm_thickness - 1, "bed_chamfer and top_radius consume the bracket thickness");
assert(socket_lead_in >= 0 && socket_lead_in < socket_depth, "socket_lead_in must fit inside socket_depth");
assert(dowel_wall > socket_lead_in + top_radius, "dowel_wall is too thin for socket_lead_in and top_radius");
assert(arm_inner_r > 10, "arm_inner_r collapsed; increase cradle_inner_d or reduce dowel_wall");
assert(dowel_chord >= bore_d + 2, "Adjacent dowel sockets come too close together");
assert(shoulder_radius > max(bed_chamfer, top_radius), "shoulder_radius must exceed bed_chamfer and top_radius");
assert(sh_dx_sq > 0 && sh_cx >= backplate_thickness, "Upper shoulder does not meet the backplate cleanly");
assert(!truss_cutout || (truss_corner_radius >= 1 && tr_c2_dx_sq > 0 && tr_c3_dy_sq > 0 && tr_c2_x > tr_c1_x + 0.5 && tr_c3_y > tr_c1_y + 0.5), "Truss cutout does not fit; disable truss_cutout or reduce truss_corner_radius or strut_width");

echo(str("Dowel bore: ", bore_d, " mm (", dowel_count, " dowels, ", cradle_inner_d, " mm clear cradle)"));
echo(str("Bracket: ", arm_thickness, " mm thick (", captured_ends ? str(end_wall, " mm cap + ", socket_depth, " mm socket") : str(socket_depth, " mm through-hole"), "), ", front_reach, " mm reach from wall"));
echo(str("Wall Control hooks: ", hook_thickness, " mm blade, ", panel_gap, " mm panel gap, ", wc_slot_pitch_y, " mm vertical pitch"));
if (captured_ends)
  echo(str("Captured dowel cut length for N-inch span: max N * 25.4 - ", dowel_cut_deduction, " mm (cut ~1/4 in / 6 mm under N inches for easy seating)"));

// MARK: Geometry

function arc_pts(cx, cy, r, a0, a1, n) =
  [
    for (i = [0:n])
      let (a = a0 + (a1 - a0) * i / n)
        [cx + r * cos(a), cy + r * sin(a)]
  ];

// Exact analytical normal-inset outline with constant vertex count
function body_outline(inset, back_ext) =
  let (r_out = arm_outer_r - inset, r_in = arm_inner_r + inset, r_tip = tip_r - inset, r_sh = shoulder_radius - inset, y_bot = backplate_bottom_y + inset, y_top = backplate_top_y - inset, tip_c = dowel_centers[dowel_count - 1])
    concat([
      [-back_ext, y_top],
      [-back_ext, y_bot]
    ], arc_pts(arc_cx, arc_cy, r_out, -90, arc_end_deg, 24), [
      for (i = [1:23])
        let (a = arc_end_deg + 180 * i / 24)
          [tip_c[0] + r_tip * cos(a), tip_c[1] + r_tip * sin(a)]
    ], arc_pts(arc_cx, arc_cy, r_in, arc_end_deg, join_deg_arc, 40), [
      for (i = [1:12])
        let (a = join_deg_sh + (90 - join_deg_sh) * i / 12)
          [sh_cx + r_sh * cos(a), sh_cy + r_sh * sin(a)]
    ]);

// Tangent-fillet cutout between backplate spine, lower strut, and cradle belly
function truss_outline(outset) =
  let (x0 = backplate_thickness - outset, y0 = backplate_bottom_y + strut_width - outset, r_arc = arm_outer_r - outset, rc = truss_corner_radius + outset, c1 = [x0 + rc, y0 + rc], c2_y = y0 + rc, c2_x = arc_cx - sqrt((r_arc + rc) * (r_arc + rc) - (c2_y - arc_cy) * (c2_y - arc_cy)), c2 = [c2_x, c2_y], a2_end = atan2(arc_cy - c2[1], arc_cx - c2[0]), c3_x = x0 + rc, c3_y = arc_cy - sqrt((r_arc + rc) * (r_arc + rc) - (c3_x - arc_cx) * (c3_x - arc_cx)), c3 = [c3_x, c3_y], a3_start = atan2(arc_cy - c3[1], arc_cx - c3[0]), ang_c2 = atan2(c2[1] - arc_cy, c2[0] - arc_cx), ang_c3 = atan2(c3[1] - arc_cy, c3[0] - arc_cx))
    concat(arc_pts(c1[0], c1[1], rc, 180, 270, 8), arc_pts(c2[0], c2[1], rc, -90, a2_end, 8), [
      for (i = [1:15])
        let (a = ang_c2 + (ang_c3 - ang_c2) * i / 16)
          [arc_cx + r_arc * cos(a), arc_cy + r_arc * sin(a)]
    ], arc_pts(c3[0], c3[1], rc, a3_start, 180, 8));

// Single closed polyhedron lofted through anticlockwise outlines along z
module stack(outlines, zs) {
  n = len(outlines[0]);
  m = len(outlines);
  polyhedron(points = [
    for (k = [0:m - 1], p = outlines[k])
      [p[0], p[1], zs[k]]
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
      let (next = (i + 1) % n)
        each [
          [k * n + i, (k + 1) * n + i, (k + 1) * n + next],
          [k * n + i, (k + 1) * n + next, k * n + next]
        ]
  ]), convexity = 8);
}

// Clip at x = 0 so the Wall Control panel-bearing face stays flat and square
module beveled_body() {
  back_ext = max(bed_chamfer, top_radius) + 1;
  bot_zs = bed_chamfer > 0 ? [-eps, bed_chamfer] : [-eps];
  bot_ins = bed_chamfer > 0 ? [bed_chamfer + eps, 0] : [0];
  top_zs = top_radius > 0 ? concat([arm_thickness - top_radius], [
    for (i = [1:top_round_steps])
      arm_thickness - top_radius + top_radius * sin(90 * i / top_round_steps)
  ]) : [arm_thickness];
  top_ins = top_radius > 0 ? concat([0], [
    for (i = [1:top_round_steps])
      top_radius * (1 - cos(90 * i / top_round_steps))
  ]) : [0];
  zs = concat(bot_zs, top_zs);
  ins = concat(bot_ins, top_ins);
  outlines = [
    for (d = ins)
      body_outline(d, back_ext)
  ];
  intersection() {
    stack(outlines, zs);
    translate([0, backplate_bottom_y - 10, -2 * eps])
      cube([front_reach + 20, backplate_top_y - backplate_bottom_y + 30, arm_thickness + 4 * eps]);
  }
}

module truss_window_cut() {
  bot_zs = bed_chamfer > 0 ? [-eps, bed_chamfer] : [-eps];
  bot_outs = bed_chamfer > 0 ? [bed_chamfer + eps, 0] : [0];
  top_zs = top_radius > 0 ? concat([arm_thickness - top_radius], [
    for (i = [1:top_round_steps - 1])
      arm_thickness - top_radius + top_radius * sin(90 * i / top_round_steps)
  ], [arm_thickness + eps]) : [arm_thickness + eps];
  top_outs = top_radius > 0 ? concat([0], [
    for (i = [1:top_round_steps - 1])
      top_radius * (1 - cos(90 * i / top_round_steps))
  ], [top_radius + eps]) : [0];
  zs = concat(bot_zs, top_zs);
  outs = concat(bot_outs, top_outs);
  outlines = [
    for (d = outs)
      truss_outline(d)
  ];
  stack(outlines, zs);
}

// Bury hook roots inside the spine and push eps past z = 0 for a single plate face
module wall_control_hooks() {
  y0 = wc_slot_pitch_y;
  translate([0, 0, -eps])
    linear_extrude(height = hook_thickness + eps) {
      polygon([
        [hook_embed, 0],
        [-panel_gap, 0],
        [-panel_gap, -hook_drop],
        [-panel_gap - 2.0, -hook_drop],
        [-hook_depth, 4.5],
        [-hook_depth, hook_neck_h - 3.0],
        [-panel_gap - 2.5, hook_neck_h],
        [hook_embed, hook_neck_h],
      ]);
      polygon([
        [hook_embed, y0],
        [-panel_gap, y0],
        [-panel_gap, y0 - hook_drop],
        [-panel_gap - 2.0, y0 - hook_drop],
        [-hook_depth, y0 + 4.5],
        [-hook_depth, y0 + wc_slot_height + upper_ear_h - 2.5],
        [-hook_depth + 2.5, y0 + wc_slot_height + upper_ear_h],
        [-upper_gap, y0 + wc_slot_height + upper_ear_h],
        [-upper_gap - upper_throat_extra, y0 + hook_neck_h + 2.0],
        [-upper_gap - upper_throat_extra, y0 + hook_neck_h],
        [hook_embed, y0 + hook_neck_h],
      ]);
    }
}

module dowel_sockets() {
  z_floor = captured_ends ? end_wall : -2 * eps;
  bore_h = arm_thickness - z_floor + 2 * eps;
  for(p = dowel_centers) {
    translate([p[0], p[1], z_floor])
      cylinder(d = bore_d, h = bore_h);
    if (socket_lead_in > 0)
      translate([p[0], p[1], arm_thickness - socket_lead_in])
        cylinder(d1 = bore_d, d2 = bore_d + 2 * (socket_lead_in + eps), h = socket_lead_in + eps);
    if (!captured_ends && socket_lead_in > 0)
      translate([p[0], p[1], -eps])
        cylinder(d1 = bore_d + 2 * (socket_lead_in + eps), d2 = bore_d, h = socket_lead_in + eps);
  }
}

module bracket() {
  intersection() {
    difference() {
      union() {
        beveled_body();
        wall_control_hooks();
      }
      if (truss_cutout)
        truss_window_cut();
      dowel_sockets();
    }
    translate([-hook_depth - 5, backplate_bottom_y - 10, 0])
      cube([front_reach + hook_depth + 25, wc_slot_pitch_y + wc_slot_height + upper_ear_h - backplate_bottom_y + 20, arm_thickness + 5]);
  }
}

mirror([1, 0, 0])
  bracket();
