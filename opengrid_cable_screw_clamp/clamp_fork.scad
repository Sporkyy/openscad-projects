// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre

// MARK: Dimensions

// Cable slot and working length above the saddle
cable_gap = 10.5; // mm
post_length = 25; // mm

// MARK: Tuning

saddle_height = 3; // mm, fork base thickness under the cable
saddle_radius = 1; // mm, inside corners under the cable
tenon_corner_chamfer = 0.8; // mm, 45 deg bed relief and corner glue channels
tenon_tip_chamfer = 0.8; // mm, 45 deg insertion lead-in at the tenon end

/* [Hidden] */

// MARK: Ring Nut Interface

// Matched nominal 2-start 45 deg trapezoidal thread; clearance lives in the ring
thread_starts = 2;
thread_pitch = 3;
thread_crest_radius = 10.45;
thread_root_radius = 9.25;
thread_crest_width = 0.3;
thread_flank_angle = 45;

// MARK: Snap Interface

// Centered rectangular tenon matched to clamp_snap's through-mortise
tenon_width = 10.4;
tenon_length = 12;
tenon_depth = 6;

// MARK: Derived

base_radius = 11.2;
bed_x = -tenon_width / 2;
top_z = saddle_height + post_length;
thread_lead = thread_starts * thread_pitch;
lead_in = thread_crest_radius - thread_root_radius;
thread_step_count = 120;
thread_root_overlap = 0.08;
thread_foot_width = thread_crest_width / 2 + (thread_crest_radius - thread_root_radius + thread_root_overlap) / tan(thread_flank_angle);
thread_start = saddle_height - thread_pitch;
thread_steps = ceil((top_z + thread_pitch - thread_start) / thread_lead) * thread_step_count;
tenon_overlap = 0.5;

$fn = thread_step_count;
eps = 0.01;

// MARK: Checks

assert(cable_gap > 2 * saddle_radius, "Leave a flat floor between the saddle fillets");
assert(cable_gap / 2 <= thread_root_radius - 2, "Keep at least 2 mm of material behind each thread");
assert(saddle_height >= 2, "Keep the saddle at least 2 mm thick");
assert(saddle_radius >= 0.5 && saddle_radius < saddle_height, "Saddle radius outside the fillet limits");
assert(post_length > 2 * lead_in + thread_lead, "Leave at least one full turn between the lead-ins");
assert(thread_foot_width < thread_pitch / 2, "Adjacent turns of the helix overlap");
assert(tenon_width > 0 && tenon_length > 0 && tenon_depth > 0, "Tenon dimensions must be positive");
assert(tenon_corner_chamfer >= 0.4, "Keep tenon_corner_chamfer at least 0.4 mm for bed and corner relief");
assert(tenon_tip_chamfer >= 0 && tenon_tip_chamfer < tenon_depth, "Tip chamfer outside the tenon depth");
assert(tenon_corner_chamfer + tenon_tip_chamfer < min(tenon_width, tenon_length) / 2, "Tenon chamfers exceed the tenon cross section");
assert(norm([tenon_width / 2, tenon_length / 2]) < base_radius, "Tenon corners extend past the fork saddle");
assert(tenon_overlap < saddle_height, "Tenon overlap reaches into the cable channel");

echo(str("Cable gap: ", cable_gap, " mm, post length: ", post_length, " mm, saddle height: ", saddle_height, " mm"));
echo(str("Thread: ", 2 * thread_crest_radius, " mm crest diameter, ", thread_pitch, " mm pitch, ", thread_starts, "-start (", thread_lead, " mm lead), ", thread_flank_angle, " deg flanks"));
echo(str("Tenon: ", tenon_width, " x ", tenon_length, " x ", tenon_depth, " mm"));

// MARK: Thread

// Trapezoidal ridge swept along a right-hand helix, with triangulated flanks
module thread_ridge() {
  profile = [
    [thread_root_radius - thread_root_overlap, -thread_foot_width],
    [thread_crest_radius, -thread_crest_width / 2],
    [thread_crest_radius, thread_crest_width / 2],
    [thread_root_radius - thread_root_overlap, thread_foot_width],
  ];
  points = [
    for (i = [0:thread_steps], p = profile)
      let (a = i * 360 / thread_step_count)
        [p[0] * cos(a), p[0] * sin(a), thread_start + i * thread_lead / thread_step_count + p[1]]
  ];
  faces = concat([
    [3, 2, 1, 0]
  ], [
    for (i = [0:thread_steps - 1], j = [0:3])
      let (a = 4 * i + j, b = 4 * i + (j + 1) % 4)
        each [
          [a, b + 4, a + 4],
          [a, b, b + 4]
        ]
  ], [
    [4 * thread_steps, 4 * thread_steps + 1, 4 * thread_steps + 2, 4 * thread_steps + 3]
  ]);
  polyhedron(points, faces, convexity = 8);
}

module threaded_blank() {
  intersection() {
    union() {
      translate([0, 0, saddle_height - eps])
        cylinder(r = thread_root_radius, h = post_length + eps);
      for(s = [0:thread_starts - 1])
        rotate([0, 0, s * 360 / thread_starts])
          thread_ridge();
    }
    rotate_extrude()
      polygon([
        [0, saddle_height - eps],
        [thread_root_radius + eps, saddle_height - eps],
        [thread_crest_radius + eps, saddle_height + lead_in],
        [thread_crest_radius + eps, top_z - lead_in],
        [thread_root_radius + eps, top_z],
        [0, top_z],
      ]);
  }
}

// MARK: Geometry

// One solid lofted through anticlockwise outlines along z, avoiding coplanar seams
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
      [k * n + i, (k + 1) * n + i, (k + 1) * n + (i + 1) % n, k * n + (i + 1) % n]
  ]));
}

// Channel in the assembled YZ plane, with circular relief at the post roots
module cable_cut() {
  w = cable_gap / 2;
  r = saddle_radius;
  translate([bed_x - eps, 0, 0])
    rotate([90, 0, 90])
      linear_extrude(height = 2 * base_radius)
        polygon(concat([
          [-w, top_z + eps]
        ], [
          for (a = [180:5:270])
            [-w + r + r * cos(a), saddle_height + r + r * sin(a)]
        ], [
          for (a = [270:5:360])
            [w - r + r * cos(a), saddle_height + r + r * sin(a)]
        ], [
          [w, top_z + eps]
        ]));
}

// Push the -x face out along the 45 deg corner lines so the bed clip owns x = bed_x
function tenon_outline(hx, hy, c, extra_neg_x = 0) =
  [
    [hx, hy - c],
    [hx - c, hy],
    [-hx + c, hy],
    [-hx - extra_neg_x, hy - c - extra_neg_x],
    [-hx - extra_neg_x, -hy + c + extra_neg_x],
    [-hx + c, -hy],
    [hx - c, -hy],
    [hx, -hy + c],
  ];

module tenon() {
  hx = tenon_width / 2;
  hy = tenon_length / 2;
  c = tenon_corner_chamfer;
  t = tenon_tip_chamfer;
  body = tenon_outline(hx, hy, c, eps);
  if (t > 0) {
    tip = tenon_outline(hx - t, hy - t, c, 0);
    stack([tip, body, body], [-tenon_depth, -tenon_depth + t + eps, tenon_overlap]);
  } else {
    stack([body, body], [-tenon_depth, tenon_overlap]);
  }
}

module fork() {
  intersection() {
    difference() {
      union() {
        cylinder(r = base_radius, h = saddle_height + eps);
        threaded_blank();
        tenon();
      }
      cable_cut();
    }
    // Bed flat through the tenon, saddle, and both posts
    translate([bed_x, -base_radius - eps, -tenon_depth - eps])
      cube([2 * base_radius, 2 * (base_radius + eps), top_z + tenon_depth + 2 * eps]);
  }
}

// Sideways print with the threaded axis parallel to the plate
translate([0, 0, -bed_x])
  rotate([0, -90, 0])
    fork();
