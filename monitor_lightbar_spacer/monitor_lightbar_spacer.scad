// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// Vented rear-step spacer adding flat top and rear clamp depth behind a
// thin OLED panel (sized for a 42-inch LG C5 OLED and BenQ ScreenBar Halo 2)
// Modeled on its side in print orientation: X is depth, Y is height, Z is width

// MARK: Dimensions

// Measure the rear step above the TV electronics housing and the light bar clamp
panel_drop = 42; // mm, thin panel back above the sloped shoulder
bevel_drop = 6; // mm, vertical drop across the sloped rear shoulder
housing_step = 32; // mm, rear housing depth behind the thin panel
spacer_width = 82; // mm, side-to-side width matching the light bar clamp
// (Front bonding face stays flat for 30 mm adhesive pads or tape strips)

// MARK: Tuning

top_rear_radius = 2.5; // mm, vertical round on top-rear edge
shoulder_relief = 1.5; // mm, corner clearance at panel-to-housing crease
bed_chamfer = 0.8; // mm, 45 deg chamfer on z=0 bed edge
end_chamfer = 0.8; // mm, 45 deg chamfer on top end edge

// Side-exhaust airflow plenum over the rear housing cooling vents
vent_plenum = true;
front_wall = 5.0; // mm, solid wall behind front adhesive face
rear_wall = 5.0; // mm, solid wall behind rear counterweight face
bottom_wall = 3.5; // mm, shell resting on sloped rear shoulder
plenum_height = 18.0; // mm, height from shoulder top to plenum roof
end_foot = 7.0; // mm, solid end frame outside intake ports
vent_rib = 6.0; // mm, solid bridge between bottom intake ports
vent_count = 2; // count of 45 deg gabled bottom intake ports

$fn = 64;

/* [Hidden] */

// MARK: Derived

total_height = panel_drop + bevel_drop;
front_flat_h = panel_drop - shoulder_relief;
shoulder_angle = atan2(bevel_drop, housing_step);

plenum_x0 = front_wall;
plenum_x1 = housing_step - rear_wall;
plenum_w = plenum_x1 - plenum_x0;
plenum_top = bevel_drop + plenum_height;
top_deck_meat = total_height - plenum_top;
plenum_y_front = bevel_drop * (1 - plenum_x0 / housing_step) + bottom_wall;
plenum_y_rear = bevel_drop * (1 - plenum_x1 / housing_step) + bottom_wall;

// Narrow intake ports by 1 mm per side so cuts never touch plenum sidewalls
intake_x0 = plenum_x0 + 1;
intake_x1 = plenum_x1 - 1;
intake_w = intake_x1 - intake_x0;
intake_gable_rise = intake_w / 2;
intake_y_top = min(plenum_top - 2, max(plenum_y_front, plenum_y_rear) + 6);

usable_vent_z = spacer_width - 2 * end_foot;
port_z_span = vent_count > 0 ? (usable_vent_z - (vent_count - 1) * vent_rib) / vent_count : 0;

// MARK: Checks

echo(str("overall envelope = ", housing_step, " mm deep x ", total_height, " mm tall x ", spacer_width, " mm wide"));
echo(str("flat front adhesive face = ", spacer_width, " x ", front_flat_h, " mm, shoulder bevel = ", round(shoulder_angle * 100) / 100, " deg"));
if (vent_plenum)
  echo(str("vent plenum = ", plenum_w, " mm deep, solid top deck = ", top_deck_meat, " mm, intakes = ", vent_count, " x ", round(port_z_span * 100) / 100, " x ", intake_w, " mm"));

assert(panel_drop > 0 && housing_step > 0 && spacer_width > 0, "Primary dimensions must be positive");
assert(bevel_drop >= 0, "bevel_drop cannot be negative");
assert(top_rear_radius >= 0 && top_rear_radius < housing_step / 2 && top_rear_radius < panel_drop, "top_rear_radius exceeds outer profile");
assert(shoulder_relief >= 0 && shoulder_relief < panel_drop - 5 && shoulder_relief < housing_step / 2, "shoulder_relief exceeds front or bottom span");
assert(bed_chamfer >= 0 && end_chamfer >= 0 && bed_chamfer + end_chamfer < spacer_width / 2, "End chamfers exceed spacer_width");
assert(!vent_plenum || (front_wall > max(bed_chamfer, end_chamfer) && rear_wall > max(bed_chamfer, end_chamfer) && bottom_wall > max(bed_chamfer, end_chamfer)), "Plenum walls must exceed end chamfers");
assert(!vent_plenum || plenum_w >= 6, "plenum_w leaves less than 6 mm airflow channel");
assert(!vent_plenum || top_deck_meat >= 6, "top_deck_meat leaves less than 6 mm solid under top deck");
assert(!vent_plenum || plenum_top > max(plenum_y_front, plenum_y_rear) + 4, "plenum_height is too shallow above the sloped floor");
assert(!vent_plenum || end_foot > max(bed_chamfer, end_chamfer) + 1, "end_foot is too narrow for end chamfers");
assert(!vent_plenum || (vent_rib >= 2 && vent_count >= 1), "vent_count must be at least 1 and vent_rib at least 2 mm");
assert(!vent_plenum || port_z_span >= intake_gable_rise + 2, "Intake ports are too short for 45 deg gable roofs");

// MARK: Outer body

function arc_points(cx, cy, r, a0, a1, steps) =
  [
    for (i = [0:steps])
      let (a = a0 + (a1 - a0) * i / steps)
        [cx + r * cos(a), cy + r * sin(a)],
  ];

// Counter-clockwise 2D side profile in (depth X, height Y)
function outer_profile_pts() =
  let (arc_steps = max(8, ceil($fn / 4)), front_bottom = shoulder_relief > 0 ? [
    [0, bevel_drop + shoulder_relief],
    [shoulder_relief, bevel_drop * (1 - shoulder_relief / housing_step)],
  ] : [
    [0, bevel_drop]
  ], top_rear = top_rear_radius > 0 ? arc_points(housing_step - top_rear_radius, total_height - top_rear_radius, top_rear_radius, 0, 90, arc_steps) : [
    [housing_step, total_height]
  ])
    concat(front_bottom, [
      [housing_step, 0]
    ], top_rear, [
      [0, total_height]
    ]);

// Exact miter inset keeps every 45 deg end chamfer uniform around corners and arcs
function edge_inward_normal(a, b) =
  let (dx = b[0] - a[0], dy = b[1] - a[1], len = sqrt(dx * dx + dy * dy))
    [-dy / len, dx / len];

function inset_poly(pts, d) =
  let (n = len(pts))
    [
      for (i = [0:n - 1])
        let (p_prev = pts[(i + n - 1) % n], p_curr = pts[i], p_next = pts[(i + 1) % n], n1 = edge_inward_normal(p_prev, p_curr), n2 = edge_inward_normal(p_curr, p_next), denom = 1 + n1[0] * n2[0] + n1[1] * n2[1], sx = d * (n1[0] + n2[0]) / denom, sy = d * (n1[1] + n2[1]) / denom)
          [p_curr[0] + sx, p_curr[1] + sy],
    ];

module outer_body() {
  base_pts = outer_profile_pts();
  n = len(base_pts);
  rings = concat(bed_chamfer > 0 ? [
    [0, inset_poly(base_pts, bed_chamfer)]
  ] : [
    [0, base_pts]
  ], bed_chamfer > 0 ? [
    [bed_chamfer, base_pts]
  ] : [], end_chamfer > 0 ? [
    [spacer_width - end_chamfer, base_pts]
  ] : [], end_chamfer > 0 ? [
    [spacer_width, inset_poly(base_pts, end_chamfer)]
  ] : [
    [spacer_width, base_pts]
  ]);
  ring_count = len(rings);
  verts = [
    for (r = [0:ring_count - 1])
      for (i = [0:n - 1])
        [rings[r][1][i][0], rings[r][1][i][1], rings[r][0]],
  ];
  bottom_face = [
    for (i = [0:n - 1])
      i
  ];
  top_base = (ring_count - 1) * n;
  top_face = [
    for (i = [n - 1:-1:0])
      top_base + i
  ];
  side_faces = [
    for (r = [0:ring_count - 2])
      for (i = [0:n - 1])
        let (j = (i + 1) % n, a0 = r * n + i, a1 = r * n + j, b0 = (r + 1) * n + i, b1 = (r + 1) * n + j)
          each [
            [a0, b1, a1],
            [a0, b0, b1]
          ],
  ];
  // Winding is clockwise viewed from outside per OpenSCAD polyhedron convention
  polyhedron(points = verts, faces = concat([bottom_face, top_face], side_faces), convexity = 4);
}

// MARK: Vent plenum

module plenum_cut() {
  translate([0, 0, -1])
    linear_extrude(spacer_width + 2)
      offset(r = 2)
        offset(delta = -2)
          polygon([
            [plenum_x0, plenum_y_front],
            [plenum_x1, plenum_y_rear],
            [plenum_x1, plenum_top],
            [plenum_x0, plenum_top],
          ]);
}

module intake_ports_cut() {
  mid_x = (intake_x0 + intake_x1) / 2;
  for(i = [0:vent_count - 1]) {
    z0 = end_foot + i * (port_z_span + vent_rib);
    z1 = z0 + port_z_span;
    translate([0, intake_y_top, 0])
      rotate([90, 0, 0])
        linear_extrude(intake_y_top + 2)
          polygon([
            [intake_x0, z0],
            [intake_x1, z0],
            [intake_x1, z1 - intake_gable_rise],
            [mid_x, z1],
            [intake_x0, z1 - intake_gable_rise],
          ]);
  }
}

// MARK: Assembly

module monitor_lightbar_spacer() {
  difference() {
    outer_body();
    if (vent_plenum) {
      plenum_cut();
      intake_ports_cut();
    }
  }
}

monitor_lightbar_spacer();
