// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// Vented rear-step spacer adding flat top and rear clamp depth behind a
// thin OLED panel (sized for a 42-inch LG C5 OLED and BenQ ScreenBar Halo 2)
// Modeled front-face down in print orientation: X is width, Y is height, Z is depth

// MARK: Dimensions

// Measure the rear step above the TV electronics housing and the light bar clamp
panel_drop = 42; // mm, thin panel back above the sloped shoulder
bevel_drop = 10; // mm, vertical drop across the sloped rear shoulder
housing_step = 32; // mm, rear housing depth behind the thin panel
spacer_width = 110; // mm, wider than clamp for side-to-side adjustment
// (Flat front face sits on the build plate for smooth 30 mm adhesive pad bonding)

// MARK: Tuning

top_rear_chamfer = 2.0; // mm, 45 deg break on top-rear edge
shoulder_relief = 1.5; // mm, 45 deg corner clearance at panel-to-housing crease
end_chamfer = 0.8; // mm, 45 deg bevel on left and right end faces

// Side-exhaust airflow plenum over the rear housing cooling vents
vent_plenum = true;
front_wall = 5.0; // mm, solid wall behind front adhesive face
rear_wall = 5.0; // mm, solid wall behind rear counterweight face
bottom_wall = 3.5; // mm, shell resting on sloped rear shoulder
plenum_height = 18.0; // mm, height from shoulder top to plenum roof
end_foot = 8.0; // mm, solid end frame outside intake ports
vent_rib = 6.0; // mm, solid bridge between bottom intake ports
vent_count = 3; // count of 45 deg gabled bottom intake ports

$fn = 64;

/* [Hidden] */

// MARK: Derived

total_height = panel_drop + bevel_drop;
front_flat_h = panel_drop - shoulder_relief;
shoulder_slope = bevel_drop / housing_step;
shoulder_angle = atan2(bevel_drop, housing_step);

// Intersect the 45 deg crease relief cleanly with the sloped shoulder
relief_z = shoulder_relief > 0 ? shoulder_relief / (1 - shoulder_slope) : 0;
relief_y = bevel_drop + shoulder_relief - relief_z;

// Side-to-side plenum profile with 45 deg upper ceiling flanks toward +Z
z_p0 = front_wall;
z_p_apex = housing_step - rear_wall;
y_p_top = bevel_drop + plenum_height;
top_deck_meat = total_height - y_p_top;
y_p_bot_front = bevel_drop * (1 - z_p0 / housing_step) + bottom_wall;

plenum_gable_rise = min(z_p_apex - z_p0 - 4, (y_p_top - y_p_bot_front) / 2);
z_p_eave_top = z_p_apex - plenum_gable_rise;
y_p_apex = y_p_top - plenum_gable_rise;
z_p_eave_bot = (bevel_drop + bottom_wall + z_p_apex - y_p_apex) / (1 + shoulder_slope);
y_p_eave_bot = y_p_apex - (z_p_apex - z_p_eave_bot);

// Bottom intake ports in (X, Z), strictly inside the plenum front wall
usable_vent_x = spacer_width - 2 * end_foot;
port_x_span = vent_count > 0 ? (usable_vent_x - (vent_count - 1) * vent_rib) / vent_count : 0;
intake_z0 = z_p0 + 1;
intake_z_eave = intake_z0 + 3.0;
intake_gable_rise = port_x_span / 2;
intake_z_apex = intake_z_eave + intake_gable_rise;
intake_y_top = y_p_apex - 1;

// MARK: Checks

echo(str("overall envelope = ", spacer_width, " mm wide x ", total_height, " mm tall x ", housing_step, " mm deep"));
echo(str("flat front adhesive face = ", spacer_width, " x ", front_flat_h, " mm, shoulder bevel = ", round(shoulder_angle * 100) / 100, " deg"));
if (vent_plenum)
  echo(str("vent plenum = ", round((y_p_top - y_p_bot_front) * 100) / 100, " x ", z_p_apex - z_p0, " mm, solid top deck = ", top_deck_meat, " mm, intakes = ", vent_count, " x ", round(port_x_span * 100) / 100, " mm"));

assert(panel_drop > 0 && housing_step > 0 && spacer_width > 0, "Primary dimensions must be positive");
assert(bevel_drop >= 0 && bevel_drop < housing_step, "bevel_drop must stay below housing_step to print within 45 deg");
assert(top_rear_chamfer >= 0 && top_rear_chamfer < housing_step / 2 && top_rear_chamfer < panel_drop, "top_rear_chamfer exceeds outer profile");
assert(shoulder_relief >= 0 && shoulder_relief < panel_drop - 5, "shoulder_relief exceeds front span");
assert(!vent_plenum || relief_z < front_wall, "shoulder_relief reaches into front_wall");
assert(end_chamfer >= 0 && 2 * end_chamfer < spacer_width, "end_chamfer exceeds spacer_width");
assert(!vent_plenum || (z_p_eave_bot > z_p0 + 1 && z_p_eave_top > z_p0 + 1), "Plenum depth is too shallow for 45 deg ceilings");
assert(!vent_plenum || y_p_top > y_p_bot_front + 6, "plenum_height leaves too little airflow height");
assert(!vent_plenum || top_deck_meat >= 6, "top_deck_meat leaves less than 6 mm solid under top deck");
assert(!vent_plenum || end_foot > end_chamfer + 1, "end_foot is too narrow for end_chamfer");
assert(!vent_plenum || (vent_rib >= 2 && vent_count >= 1 && port_x_span >= 8), "Intake port count or rib leaves invalid port width");
assert(!vent_plenum || intake_z_apex <= z_p_apex - 1, "Intake 45 deg gable reaches too close to rear wall");
assert(!vent_plenum || (intake_y_top > y_p_bot_front + 2 && intake_y_top < y_p_top - 2), "Intake vertical depth does not terminate cleanly inside plenum");

// MARK: Outer body

// Counter-clockwise 2D profile in (height Y, depth Z)
function outer_profile_yz() =
  let (front_bottom_y = shoulder_relief > 0 ? bevel_drop + shoulder_relief : bevel_drop, top_rear = top_rear_chamfer > 0 ? [
    [total_height, housing_step - top_rear_chamfer],
    [total_height - top_rear_chamfer, housing_step],
  ] : [
    [total_height, housing_step]
  ], rear_bottom = shoulder_relief > 0 ? [
    [0, housing_step],
    [relief_y, relief_z]
  ] : [
    [0, housing_step]
  ])
    concat([
      [front_bottom_y, 0],
      [total_height, 0]
    ], top_rear, rear_bottom);

// Exact miter inset keeps 45 deg end chamfers uniform around every corner
function edge_inward_normal(a, b) =
  let (dy = b[0] - a[0], dz = b[1] - a[1], len = sqrt(dy * dy + dz * dz))
    [-dz / len, dy / len];

function inset_poly(pts, d) =
  let (n = len(pts))
    [
      for (i = [0:n - 1])
        let (p_prev = pts[(i + n - 1) % n], p_curr = pts[i], p_next = pts[(i + 1) % n], n1 = edge_inward_normal(p_prev, p_curr), n2 = edge_inward_normal(p_curr, p_next), denom = 1 + n1[0] * n2[0] + n1[1] * n2[1], sy = d * (n1[0] + n2[0]) / denom, sz = d * (n1[1] + n2[1]) / denom)
          [p_curr[0] + sy, p_curr[1] + sz],
    ];

module outer_body() {
  base_pts = outer_profile_yz();
  n = len(base_pts);
  x0 = -spacer_width / 2;
  x1 = spacer_width / 2;
  rings = concat(end_chamfer > 0 ? [
    [x0, inset_poly(base_pts, end_chamfer)]
  ] : [
    [x0, base_pts]
  ], end_chamfer > 0 ? [
    [x0 + end_chamfer, base_pts]
  ] : [], end_chamfer > 0 ? [
    [x1 - end_chamfer, base_pts]
  ] : [], end_chamfer > 0 ? [
    [x1, inset_poly(base_pts, end_chamfer)]
  ] : [
    [x1, base_pts]
  ]);
  ring_count = len(rings);
  verts = [
    for (r = [0:ring_count - 1])
      for (i = [0:n - 1])
        [rings[r][0], rings[r][1][i][0], rings[r][1][i][1]],
  ];
  left_face = [
    for (i = [0:n - 1])
      i
  ];
  right_base = (ring_count - 1) * n;
  right_face = [
    for (i = [n - 1:-1:0])
      right_base + i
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
  polyhedron(points = verts, faces = concat([left_face, right_face], side_faces), convexity = 4);
}

// MARK: Vent plenum

module plenum_cut() {
  translate([-spacer_width / 2 - 1, 0, 0])
    rotate([90, 0, 90])
      linear_extrude(spacer_width + 2)
        polygon([
          [y_p_bot_front, z_p0],
          [y_p_top, z_p0],
          [y_p_top, z_p_eave_top],
          [y_p_apex, z_p_apex],
          [y_p_eave_bot, z_p_eave_bot],
        ]);
}

module intake_ports_cut() {
  for(i = [0:vent_count - 1]) {
    x0 = -usable_vent_x / 2 + i * (port_x_span + vent_rib);
    x1 = x0 + port_x_span;
    mid_x = (x0 + x1) / 2;
    translate([0, intake_y_top, 0])
      rotate([90, 0, 0])
        linear_extrude(intake_y_top + 2)
          polygon([
            [x0, intake_z0],
            [x1, intake_z0],
            [x1, intake_z_eave],
            [mid_x, intake_z_apex],
            [x0, intake_z_eave],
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
