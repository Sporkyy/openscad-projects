// SPDX-License-Identifier: CC-BY-4.0
// SPDX-FileCopyrightText: 2026 Todd Sayre
// Sliding dovetail rectangular hygrometer mount for the narrow rear end
// of cereal_box_elevated_floor.scad
// Modeled front-face down on the build plate for support-free printing

// MARK: Dimensions

// Standard rectangular mini hygrometer
hygro_body_width = 45.2; // mm
hygro_body_height = 26.2; // mm
hygro_bezel_width = 48.0; // mm
hygro_bezel_height = 28.6; // mm

// Shared dimensions with cereal_box_elevated_floor.scad
hygro_mount_depth = 12.0; // mm
floor_thickness = 4.0; // mm
// (Keep floor_thickness, hygro_mount_depth, and dovetail values identical across both files)

// MARK: Tuning

hygro_clearance = 0.6; // mm, total added to body width and height
frame_wall = 3.5; // mm, solid border around opening
bottom_margin = 4.0; // mm, floor top face to opening bottom
frame_corner_r = 3.0; // mm, top outer corner radius
clip_lip_depth = 2.5; // mm, front lip the side clips latch behind
clip_relief = 1.0; // mm, side relief depth behind front lip

// MARK: Dovetail

dovetail_neck_w = 18; // mm, shared with elevated floor
dovetail_clearance = 0.25; // mm, perpendicular gap per 45 deg face
dovetail_tip_clearance = 0.2; // mm, keeps tenon flush under floor

$fn = 64;

/* [Hidden] */

// MARK: Derived

cutout_w = hygro_body_width + hygro_clearance;
cutout_h = hygro_body_height + hygro_clearance;
mount_w = max(cutout_w + 2 * frame_wall, hygro_bezel_width + 2 * 1.5);
mount_h = bottom_margin + cutout_h + frame_wall;

dovetail_depth = floor_thickness;
tenon_inset_x = dovetail_clearance * sqrt(2);
tenon_neck_w = dovetail_neck_w - 2 * tenon_inset_x;
tenon_depth = dovetail_depth - dovetail_tip_clearance;
tenon_base_w = tenon_neck_w + 2 * tenon_depth;
hook_per_side = (tenon_base_w - dovetail_neck_w) / 2;

side_wall_at_clip = (mount_w - (cutout_w + 2 * clip_relief)) / 2;
bezel_bottom_gap = bottom_margin - (hygro_bezel_height - cutout_h) / 2;

// MARK: Checks

echo(str("mount outer frame = ", mount_w, " x ", mount_h, " x ", hygro_mount_depth, " mm"));
echo(str("hygrometer opening = ", cutout_w, " x ", cutout_h, " mm"));
echo(str("side wall at clip relief = ", side_wall_at_clip, " mm, bezel gap above floor = ", bezel_bottom_gap, " mm"));
echo(str("dovetail hook per side = ", round(hook_per_side * 100) / 100, " mm"));
echo(str("Dovetail joint: neck=", dovetail_neck_w, " mm, depth=", dovetail_depth, " mm, length=", hygro_mount_depth, " mm"));

assert(hygro_body_width > 0 && hygro_body_height > 0, "Hygrometer body dimensions must be positive");
assert(hygro_bezel_width >= hygro_body_width && hygro_bezel_height >= hygro_body_height, "Bezel must be at least as wide and tall as body");
assert(hygro_mount_depth > 0 && floor_thickness > 0, "Depth and floor thickness must be positive");
assert(hygro_clearance >= 0, "hygro_clearance cannot be negative");
assert(frame_wall > 0 && bottom_margin > 0, "frame_wall and bottom_margin must be positive");
assert(side_wall_at_clip >= 1.5, "side_wall_at_clip leaves less than 1.5 mm side wall");
assert(bezel_bottom_gap >= 0.5, "Hygrometer bezel sits too close to the floor surface");
assert(frame_corner_r >= 0 && 2 * frame_corner_r < mount_w && frame_corner_r < mount_h, "frame_corner_r exceeds frame bounds");
assert(clip_lip_depth >= 1.0, "clip_lip_depth must be at least 1 mm");
assert(clip_relief >= 0, "clip_relief cannot be negative");
assert(clip_lip_depth + clip_relief < hygro_mount_depth - 1.0, "Clip relief reaches too close to rear face");
assert(dovetail_clearance >= 0 && dovetail_tip_clearance >= 0, "Dovetail clearances cannot be negative");
assert(tenon_neck_w >= 4, "tenon_neck_w is too narrow");
assert(tenon_depth >= 1.5, "tenon_depth is too shallow");
assert(hook_per_side >= 1.0, "Dovetail hook per side is under 1 mm");
assert(tenon_base_w <= mount_w, "Dovetail tenon base is wider than mount frame");

// MARK: Frame

module frame_profile_2d() {
  union() {
    hull() {
      translate([-mount_w / 2, 0])
        square([mount_w, 1]);
      if (frame_corner_r == 0) {
        translate([-mount_w / 2, mount_h - 1])
          square([mount_w, 1]);
      } else {
        for(sx = [-1, 1])
          translate([sx * (mount_w / 2 - frame_corner_r), mount_h - frame_corner_r])
            circle(r = frame_corner_r);
      }
    }
    // Bury tenon base 0.5 mm into the frame so the 2D union overlaps cleanly
    polygon([
      [-tenon_neck_w / 2, 0.5],
      [-tenon_neck_w / 2, 0],
      [-tenon_base_w / 2, -tenon_depth],
      [tenon_base_w / 2, -tenon_depth],
      [tenon_neck_w / 2, 0],
      [tenon_neck_w / 2, 0.5],
    ]);
  }
}

module frame_solid() {
  linear_extrude(hygro_mount_depth)
    frame_profile_2d();
}

// MARK: Cutout

module cutout_solid() {
  half_w = cutout_w / 2;
  relief_half_w = half_w + clip_relief;
  translate([0, bottom_margin + cutout_h, 0])
    rotate([90, 0, 0])
      linear_extrude(cutout_h)
        if (clip_relief == 0)
          polygon([
            [-half_w, -1],
            [-half_w, hygro_mount_depth + 1],
            [half_w, hygro_mount_depth + 1],
            [half_w, -1],
          ]);
        else
          polygon([
            [-half_w, -1],
            [-half_w, clip_lip_depth],
            [-relief_half_w, clip_lip_depth + clip_relief],
            [-relief_half_w, hygro_mount_depth + 1],
            [relief_half_w, hygro_mount_depth + 1],
            [relief_half_w, clip_lip_depth + clip_relief],
            [half_w, clip_lip_depth],
            [half_w, -1],
          ]);
}

// MARK: Assembly

module hygrometer_mount() {
  difference() {
    frame_solid();
    cutout_solid();
  }
}

hygrometer_mount();
