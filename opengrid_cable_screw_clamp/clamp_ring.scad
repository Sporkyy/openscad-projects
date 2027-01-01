// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre

// MARK: Tuning

// Radial clearance on the matched 2-start 45 deg female thread
thread_clearance = 0.25; // mm, per side
// (Increase by 0.05 mm if tight; decrease if loose)

ring_height = 12; // mm
ring_od = 26.4; // mm, outer diameter across grip lobes
grip_count = 12; // Rounded vertical finger flutes
grip_depth = 0.6; // mm, flute depth
inner_lead_in = 1.6; // mm, 45 deg internal start funnel on both ends
outer_chamfer = 0.8; // mm, 45 deg outer bevel fading flutes into smooth rims

/* [Hidden] */

// MARK: Fork Interface

// Matched to clamp_fork's nominal 2-start 45 deg trapezoidal thread
thread_starts = 2;
thread_pitch = 3;
thread_crest_radius = 10.45;
thread_root_radius = 9.25;
thread_crest_width = 0.3;
thread_flank_angle = 45;
grid_pitch = 28;

// MARK: Derived

outer_r = ring_od / 2;
bore_r = thread_root_radius + thread_clearance;
groove_r = thread_crest_radius + thread_clearance;
thread_depth = thread_crest_radius - thread_root_radius;
thread_lead = thread_starts * thread_pitch;
thread_step_count = 120;
grip_step_count = max(180, grip_count * 16);
thread_root_overlap = 0.08;
thread_foot_width = thread_crest_width / 2 + (thread_depth + thread_root_overlap) / tan(thread_flank_angle);
thread_start = -thread_pitch;
thread_steps = ceil((ring_height + 2 * thread_pitch) / thread_lead) * thread_step_count;
min_wall = outer_r - grip_depth - groove_r;
end_rim_width = outer_r - outer_chamfer - (bore_r + inner_lead_in);
neighbour_gap = grid_pitch - ring_od;

$fn = thread_step_count;
eps = 0.01;

// MARK: Checks

assert(thread_clearance >= 0.05 && thread_clearance <= 0.6, "Keep thread_clearance between 0.05 and 0.6 mm");
assert(ring_height >= 2 * inner_lead_in + thread_lead, "Make ring_height tall enough for one full turn between lead-ins");
assert(grip_count >= 0 && grip_count == floor(grip_count), "grip_count must be a whole number");
assert(grip_depth >= 0, "grip_depth cannot be negative");
assert(min_wall >= 1.4, "Ring wall behind the thread and grip flutes is too thin");
assert(inner_lead_in > thread_depth, "inner_lead_in must exceed thread_depth so threads feather clear of the ends");
assert(outer_chamfer >= grip_depth + 0.1, "Keep outer_chamfer at least 0.1 mm past grip_depth so both rims stay circular");
assert(2 * outer_chamfer < ring_height, "Outer chamfers meet at the middle of the ring");
assert(end_rim_width >= 1, "Leave at least 1 mm flat rim on each end");
assert(neighbour_gap >= 0.5, "ring_od collides with a ring in the next openGrid cell");
assert(thread_foot_width < thread_pitch / 2, "Adjacent turns of the helix overlap");

echo(str("Ring: ", ring_od, " mm OD x ", ring_height, " mm tall, ", neighbour_gap, " mm gap to adjacent openGrid cell"));
echo(str("Thread: ", 2 * bore_r, " mm minor dia, ", 2 * groove_r, " mm major dia, ", thread_clearance, " mm radial clearance, ", thread_starts, "-start (", thread_lead, " mm lead)"));
echo(str("Wall behind flutes: ", min_wall, " mm, flat bearing rim: ", end_rim_width, " mm"));

// MARK: Thread

// Helical groove cut matching clamp_fork's right-hand trapezoidal thread
module thread_groove() {
  profile = [
    [bore_r - thread_root_overlap, -thread_foot_width],
    [groove_r, -thread_crest_width / 2],
    [groove_r, thread_crest_width / 2],
    [bore_r - thread_root_overlap, thread_foot_width],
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

// MARK: Geometry

// Single closed polyhedron fading the vertical flutes into 45 deg circular rims
module ring_body() {
  n = grip_step_count;
  r_rim = outer_r - outer_chamfer;
  rs = [
    for (i = [0:n - 1])
      let (a = i * 360 / n)
        grip_count > 0 ? outer_r - grip_depth / 2 * (1 - cos(grip_count * a)) : outer_r
  ];
  z_bots = [
    for (r = rs)
      r - r_rim
  ];
  points = concat([
    for (i = [0:n - 1])
      let (a = i * 360 / n)
        [r_rim * cos(a), r_rim * sin(a), 0]
  ], [
    for (i = [0:n - 1])
      let (a = i * 360 / n)
        [rs[i] * cos(a), rs[i] * sin(a), z_bots[i]]
  ], [
    for (i = [0:n - 1])
      let (a = i * 360 / n)
        [rs[i] * cos(a), rs[i] * sin(a), ring_height - z_bots[i]]
  ], [
    for (i = [0:n - 1])
      let (a = i * 360 / n)
        [r_rim * cos(a), r_rim * sin(a), ring_height]
  ]);
  faces = concat([
    [
      for (i = [0:n - 1])
        i
    ]
  ], [
    [
      for (i = [n - 1:-1:0])
        3 * n + i
    ]
  ], [
    for (k = [0:2], i = [0:n - 1])
      let (next = (i + 1) % n)
        each [
          [k * n + i, (k + 1) * n + i, (k + 1) * n + next],
          [k * n + i, (k + 1) * n + next, k * n + next]
        ]
  ]);
  polyhedron(points, faces, convexity = 4);
}

// Phase-shift by half a step so bore rays stay clear of thread_groove vertices
module bore_cut() {
  rotate([0, 0, 180 / thread_step_count])
    rotate_extrude($fn = thread_step_count)
      polygon([
        [0, -eps],
        [bore_r + inner_lead_in + eps, -eps],
        [bore_r, inner_lead_in],
        [bore_r, ring_height - inner_lead_in],
        [bore_r + inner_lead_in + eps, ring_height + eps],
        [0, ring_height + eps],
      ]);
}

module clamp_ring() {
  difference() {
    ring_body();
    bore_cut();
    for(s = [0:thread_starts - 1])
      rotate([0, 0, s * 360 / thread_starts])
        thread_groove();
  }
}

clamp_ring();
