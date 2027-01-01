// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// SPDX-FileCopyrightText: openGrid snap profile: David D and mitufy, CC BY 4.0
// Adapted from the adhesive snap in this repository, with attribution to
// https://www.opengrid.world and https://github.com/mitufy/opengrid-projects
// Modifications: gabled relief groove, thin pry collar, and centered
// through-mortise for a glued clamp fork
// Print collar face down, with the relief slots opening upward

// MARK: Tuning

// Slip fit of the fork's tenon in the through-mortise
fit_clearance = 0.15; // mm, per side of the tenon
// (Snug slip fit for cyanoacrylate superglue)

// Pry collar over the tile face
lip_thickness = 1.2; // mm, how far the collar stands proud of the tile

// Edges
lip_corner_radius = 1.5; // mm
bed_chamfer = 0.4; // mm, 45 deg outer edge on the build plate
mortise_lead_in = 0.5; // mm, 45 deg mouth bevel and glue relief

/* [Hidden] */

// MARK: Fork Interface

// Matched fork tenon dimensions
tenon_width = 10.4;
tenon_length = 12;
tenon_depth = 6;

// Collar geometry and hidden-side mortise relief
lip_overhang = 0.8;
lip_bevel = 0.4;
mortise_back_chamfer = 0.4;

// MARK: openGrid Interface

// Reproduced from mitufy's generator, for a 28 mm pitch board
grid_pitch = 28; // Cell centre to cell centre
snap_thickness = 6.8; // Full snap: a regular board's thickness, half a Heavy one's
snap_across_flats = 24.8; // Body width across its flat faces
snap_corner_chamfer = 2.7 * sqrt(2) + 1; // Leg of the 45 deg corner chamfer

ear_height = 1.5; // How tall each corner ear is
ear_reach = 1.1; // How far an ear stands off its chamfer face
ear_tip_height = 0.4; // Height of the ear's full-reach tip, before the 45 deg taper

nub_height = 2; // How tall each face nub is
nub_reach = 0.4; // How far a nub stands off its face
nub_base_width = 10.8; // Nub width where it leaves the face
nub_tip_width = 6.8; // Nub width at full reach, before the tip rounding
nub_tip_radius = 15; // Rounding blending the nub tip into its sides
nub_face_angle = 35; // Nub top and bottom faces, degrees from vertical
nub_offset_to_front = 1.4; // Gap between the nub and the front face

slot_length = 12.4; // Length of the relief slot that frees each arm
slot_width = 0.6; // Radial width of the relief slot
slot_wall = 0.7; // Material left outboard of the slot: this is the arm
slot_offset_to_front = 0.6; // How far the slot stops short of the front face

groove_length = 12.4; // Length of the shallow groove above each slot
groove_depth = 0.8; // How far the groove cuts into the face
groove_height = 0.4; // Height of the groove
groove_offset_to_front = 0.8; // How far the groove sits from the front face
// (The standard, not knobs: change one and the snap stops fitting a board)

// MARK: Derived

half_flat = snap_across_flats / 2;
octagon_x = half_flat - snap_corner_chamfer; // Where a chamfer meets a flat

// Axis to a chamfer face, where an ear stands
chamfer_face = (half_flat + octagon_x) / sqrt(2);

ear_taper = ear_height - ear_tip_height; // Vertical run of the 45 deg underside

// Nub top and bottom close in as it reaches out, so its tip is shorter
nub_tip_height = nub_height - 2 * nub_reach / tan(nub_face_angle);
nub_root = 0.1; // Buries the nub root inside the arm wall
nub_root_height = nub_height + 2 * nub_root / tan(nub_face_angle);

// Lateral run of a nub side per unit of reach
nub_side_slope = (nub_base_width - nub_tip_width) / 2 / nub_reach;

// Tip rounding: one arc tangent to both tip face and sloped side
nub_arc_reach = nub_reach - nub_tip_radius;
nub_arc_x = nub_base_width / 2 - nub_side_slope * nub_arc_reach - nub_tip_radius * sqrt(1 + nub_side_slope * nub_side_slope);
nub_arc_sweep = atan2(1, nub_side_slope); // Where the arc leaves the side

nub_bottom = nub_offset_to_front;
nub_centre_z = nub_bottom + nub_height / 2;

// Lip outline: the snap octagon grown by lip_overhang on the flats, and on the
// corners grown past the ears as well, so every ear lands on the lip
lip_flat = half_flat + lip_overhang;
lip_chamfer_face = chamfer_face + ear_reach + lip_overhang;
lip_chamfer_half = sqrt(2) * lip_flat - lip_chamfer_face; // Half a corner face's length

// Clear gap to the same lip in the next cell
neighbour_gap = grid_pitch - 2 * lip_flat;

// Centered through-mortise and solid wall inboard of the relief slots
total_height = lip_thickness + snap_thickness;
mortise_width = tenon_width + 2 * fit_clearance;
mortise_length = tenon_length + 2 * fit_clearance;
core_half = half_flat - slot_wall - slot_width;
wall_x = core_half - mortise_width / 2;
wall_y = core_half - mortise_length / 2;
tenon_back_recess = total_height - tenon_depth;

$fa = 1;
$fs = 0.25;
eps = 0.01;
nub_over_height = nub_tip_height - 2 * eps / tan(nub_face_angle);

// MARK: Checks

assert(fit_clearance >= 0 && fit_clearance <= 0.5, "Keep fit_clearance between 0 and 0.5 mm per side");
assert(mortise_lead_in >= 0 && mortise_back_chamfer >= 0, "Mortise chamfers cannot be negative");
assert(mortise_lead_in + mortise_back_chamfer < total_height - 2, "Mortise chamfers leave too little straight wall");
assert(wall_x >= 2 && wall_y >= 2, "Mortise comes within 2 mm of the snap relief slots");
assert(mortise_width / 2 + mortise_lead_in < core_half && mortise_length / 2 + mortise_lead_in < core_half, "Mortise mouth bevel reaches the snap relief slots");
assert(tenon_back_recess >= 0.5, "Tenon sits too close to the back face of the snap");
assert(lip_thickness > 0 && lip_overhang > 0, "Lip needs a positive thickness and overhang");
assert(lip_bevel > 0 && lip_bevel < lip_overhang, "Pry bevel must be positive and stay outside the snap");
assert(bed_chamfer >= 0, "bed_chamfer cannot be negative");
assert(lip_bevel + bed_chamfer < lip_thickness, "Bevel and bed chamfer meet; thicken the lip or shrink them");
assert(neighbour_gap >= 0.5, "Lip overhang would collide with a lip in the next cell");
assert(lip_corner_radius >= 0 && lip_corner_radius * tan(22.5) <= lip_chamfer_half, "lip_corner_radius is larger than the lip's corner faces");

// Ear underside is 45 deg only when its reach and taper agree
assert(ear_taper == ear_reach, "Ear underside is no longer 45 deg: ear_height minus ear_tip_height must equal ear_reach");
assert(nub_face_angle <= 45, "Nub faces are past 45 deg from vertical");

echo(str("Snap body: ", snap_across_flats, " mm across flats, ", snap_thickness, " mm thick"));
echo(str("Lip: ", 2 * lip_flat, " mm across flats, ", lip_thickness, " mm proud of the tile"));
echo(str("Gap to a lip in the next cell: ", neighbour_gap, " mm"));
echo(str("Pry bevel: ", lip_bevel, " mm at 45 deg"));
echo(str("Through-mortise: ", mortise_width, " x ", mortise_length, " mm, ", total_height, " mm deep (", tenon_back_recess, " mm back recess)"));
echo(str("Minimum wall to relief slots: ", min(wall_x, wall_y), " mm"));

// MARK: Geometry

// Collar on the plate, with the snap and relief slots facing up

// Octagon vertices with flats at distance f and corner faces at distance c
function octagon_points(f, c) =
  let (v = sqrt(2) * c - f)
    [
      [f, v],
      [v, f],
      [-v, f],
      [-f, v],
      [-f, -v],
      [-v, -f],
      [v, -f],
      [f, -v]
    ];

function rect_points(hx, hy) =
  [
    [hx, hy],
    [-hx, hy],
    [-hx, -hy],
    [hx, -hy]
  ];

module octagon(f, c) {
  polygon(octagon_points(f, c));
}

// One solid lofted through anticlockwise outlines along z, leaving no shared
// plane between the body and corner ears for the boolean to seam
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

// Lip outline with rounded corners, shrunk by inset for the chamfers
module lip_outline(inset) {
  offset(delta = -inset)
    offset(r = lip_corner_radius)
      offset(delta = -lip_corner_radius)
        octagon(lip_flat, lip_chamfer_face);
}

// Hull runs from the thin slabs' outer faces, so each slope rises exactly its
// own run and both edges stay 45 deg
module lip() {
  hull() {
    linear_extrude(height = eps)
      lip_outline(bed_chamfer);
    translate([0, 0, bed_chamfer])
      linear_extrude(height = lip_thickness - lip_bevel - bed_chamfer)
        lip_outline(0);
    translate([0, 0, lip_thickness - eps])
      linear_extrude(height = eps)
        lip_outline(lip_bevel);
  }
}

// Snap body and corner ears as one polyhedron, sunk eps into the collar
module snap_body() {
  body_outline = octagon_points(half_flat, chamfer_face);
  ear_outline = octagon_points(half_flat, chamfer_face + ear_reach);
  stack([ear_outline, ear_outline, body_outline, body_outline], [-eps, ear_tip_height, ear_height, snap_thickness]);
}

// Half a nub's plan outline on the +y face, buried root round to mid tip
function nub_half_outline() =
  concat([
    [nub_base_width / 2 + nub_side_slope * nub_root, half_flat - nub_root]
  ], [
    for (i = [0:16])
      let (a = nub_arc_sweep * (1 - i / 16))
        [nub_arc_x + nub_tip_radius * sin(a), half_flat + nub_arc_reach + nub_tip_radius * cos(a)]
  ]);

// Plan outline crossed with a wedge closing top and bottom at nub_face_angle,
// extended inward by nub_root and outward by eps to avoid coplanar faces
module nub() {
  intersection() {
    translate([0, 0, -eps])
      linear_extrude(height = snap_thickness + 2 * eps)
        polygon(concat(nub_half_outline(), [
          for (i = [len(nub_half_outline()) - 1:-1:0])
            [-nub_half_outline()[i][0], nub_half_outline()[i][1]]
        ]));
    rotate([90, 0, 90])
      linear_extrude(height = 2 * snap_across_flats, center = true)
        polygon([
          [half_flat - nub_root, nub_centre_z - nub_root_height / 2],
          [half_flat + nub_reach + eps, nub_centre_z - nub_over_height / 2],
          [half_flat + nub_reach + eps, nub_centre_z + nub_over_height / 2],
          [half_flat - nub_root, nub_centre_z + nub_root_height / 2],
        ]);
  }
}

// Slot freeing one arm, open out of the back face, so no roof to bridge
module relief_slot() {
  translate([0, half_flat - slot_wall - slot_width / 2, slot_offset_to_front])
    hull() {
      for(s = [-1, 1])
        translate([s * (slot_length - slot_width) / 2, 0, 0])
          cylinder(d = slot_width, h = snap_thickness, $fn = 32);
    }
}

// Standard relief-groove mouth with a 45 deg gable for a roof
// Eps drop at the outboard point to keep it on the same 45 deg line
module face_groove() {
  groove_top = groove_offset_to_front + groove_height;
  groove_peak = groove_depth / 2;
  rotate([0, 0, 90])
    rotate([90, 0, 0])
      linear_extrude(height = groove_length, center = true)
        polygon([
          [half_flat + eps, groove_offset_to_front],
          [half_flat - groove_depth, groove_offset_to_front],
          [half_flat - groove_depth, groove_top],
          [half_flat - groove_peak, groove_top + groove_peak],
          [half_flat + eps, groove_top - eps],
        ]);
}

module snap() {
  difference() {
    union() {
      snap_body();
      for(a = [0:90:270])
        rotate([0, 0, a])
          nub();
    }
    for(a = [0:90:270])
      rotate([0, 0, a]) {
        relief_slot();
        face_groove();
      }
  }
}

// Single lofted solid extending eps past both faces to prevent coplanar seams
module mortise() {
  hx = mortise_width / 2;
  hy = mortise_length / 2;
  bottom_outlines = mortise_lead_in > 0 ? [rect_points(hx + mortise_lead_in + eps, hy + mortise_lead_in + eps), rect_points(hx, hy)] : [rect_points(hx, hy)];
  bottom_zs = mortise_lead_in > 0 ? [-eps, mortise_lead_in] : [-eps];
  top_outlines = mortise_back_chamfer > 0 ? [rect_points(hx, hy), rect_points(hx + mortise_back_chamfer + eps, hy + mortise_back_chamfer + eps)] : [rect_points(hx, hy)];
  top_zs = mortise_back_chamfer > 0 ? [total_height - mortise_back_chamfer, total_height + eps] : [total_height + eps];
  stack(concat(bottom_outlines, top_outlines), concat(bottom_zs, top_zs));
}

difference() {
  union() {
    lip();
    translate([0, 0, lip_thickness])
      snap();
  }
  mortise();
}
