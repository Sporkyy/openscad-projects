# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2026 Todd Sayre
"""Run separately from the Python-only suite because these tests launch OpenSCAD."""

import io
import subprocess
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))

import build
import overhangs


class RenderTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.openscad = build.find_openscad()

    def render(self, part, stem=None, **settings):
        filename = stem or part
        source = build.ROOT / part / f"{filename}.scad"
        overrides = [
            arg for key, value in settings.items() for arg in ("-D", f"{key}={value}")
        ]
        with tempfile.TemporaryDirectory() as directory:
            mesh = Path(directory) / f"{filename}.stl"
            command = [
                *self.openscad,
                "--hardwarnings",
                "--export-format",
                "binstl",
                *overrides,
                "-o",
                str(mesh),
                str(source),
            ]
            log = io.StringIO()
            try:
                with redirect_stdout(log):
                    build.run_export(command, filename)
            except build.BuildError as error:
                raise build.BuildError(f"{error}\n{log.getvalue()}") from error
            facets = list(overhangs.read_facets(mesh))
        closure = overhangs.closure_of(facets)
        self.assertTrue(closure.closed, closure)
        self.assertEqual(closure.degenerate_facets, 0)
        self.assertEqual(overhangs.past_limit(overhangs.group_facets(facets)[1]), [])
        return log.getvalue(), facets

    def test_saddle_wings_at_tile_thresholds(self):
        for tiles, diameter in enumerate(
            (59.6, 99.2, 138.8, 178.4, 218, 257.6, 297.2), 1
        ):
            with self.subTest(diameter=diameter):
                _, facets = self.render(
                    "openconnect_cable_saddle",
                    coil_inner_d=diameter,
                    saddle_clearance=5,
                    band_thickness=5,
                    plate_tiles_across_max=0,
                    plate_tiles_up_min=1,
                    wall_thickness=2,
                )
                heights = [z for _, face in facets for _, _, z in face]
                self.assertAlmostEqual(min(heights), 0)
                self.assertAlmostEqual(max(heights), tiles * 28)

    def test_anchor_minimum_height(self):
        settings = {
            "tie_width": 3.5,
            "tie_thickness": 1.3,
            "tie_clearance": 0.6,
            "min_deck": 1.6,
            "tube_od": 30,
            "hole_clearance": 0.6,
            "wall_meat": 5,
            "bend_radius": 4,
        }
        log, _ = self.render("shelf_tube_anchor", collar_height=9.2, **settings)
        self.assertIn("deck over the gable and under the channel floor = 1.6 mm", log)
        with self.assertRaisesRegex(
            build.BuildError, "collar_height leaves less than min_deck"
        ):
            self.render("shelf_tube_anchor", collar_height=9.199, **settings)

    def test_fractional_bolster_preserves_bottom_shoulder(self):
        _, facets = self.render(
            "single_screwdriver_holder",
            middle_bore="true",
            bolster_l=10.4,
            bolster_end_clearance=0.5,
            bottom_thickness=4,
            handle_depth=12,
            hanger_engagement=18,
            hanger_thickness=2,
            hanger_clearance=0.5,
            roof_meat=4,
        )
        levels = {round(z, 4) for _, face in facets for _, _, z in face}
        self.assertTrue({4, 14.9, 26.9} <= levels, levels)

    def test_anchor_clearance_from_post_surface(self):
        for clearance in (0, 0.6, 1.2):
            with self.subTest(clearance=clearance):
                # Keep the printed bore fixed while varying the post inside it
                post = 30.6 - clearance
                log, facets = self.render(
                    "shelf_tube_anchor",
                    tube_od=post,
                    hole_clearance=clearance,
                    wall_meat=5,
                    tie_thickness=1.3,
                    tie_clearance=0.6,
                    bend_radius=4,
                    straight_run=3,
                )
                reach = max(x for _, face in facets for x, _, _ in face) - post / 2
                self.assertIn(f"post to wall, centred = {reach:g} mm", log)
                self.assertIn(
                    f"post to wall, allowing for play = {reach + clearance / 2:g} mm",
                    log,
                )

    def test_curved_holder_configurations(self):
        cases = (
            ("default", {}),
            (
                "wide_cord_slot",
                {"bottom_opening_width": 50, "cord_slot_width": 54},
            ),
            ("no_cord_slot", {"cord_slot": "false"}),
            (
                "closed_solid",
                {
                    "bottom_opening": "false",
                    "cord_slot": "false",
                    "side_opening": "false",
                },
            ),
        )
        for name, settings in cases:
            with self.subTest(case=name):
                self.render("openconnect_curved_holder", **settings)

    def test_captive_holder_and_lid(self):
        def boss_line(log):
            matches = [line for line in log.splitlines() if "Boss centres:" in line]
            self.assertEqual(len(matches), 1, log)
            return matches[0]

        for name, settings in (
            ("default", {}),
            (
                "wide_non_flared",
                {
                    "item_width": 65,
                    "item_depth": 20,
                    "item_height": 50,
                    "flare_for_two_connectors": "false",
                },
            ),
        ):
            with self.subTest(case=name):
                body_log, _ = self.render("openconnect_captive_holder", **settings)
                lid_log, _ = self.render(
                    "openconnect_captive_holder",
                    stem="openconnect_captive_holder_lid",
                    **settings,
                )
                self.assertEqual(boss_line(body_log), boss_line(lid_log))

        with self.subTest(case="no_cord_slot"):
            self.render("openconnect_captive_holder", cord_slot="false")

    def test_cereal_box_elevated_floor_and_hygrometer_mount(self):
        def joint_line(log):
            matches = [line for line in log.splitlines() if "Dovetail joint:" in line]
            self.assertEqual(len(matches), 1, log)
            return matches[0]

        for name, floor_settings, mount_settings in (
            ("default", {}, {}),
            (
                "thicker_floor",
                {"floor_thickness": 5},
                {"floor_thickness": 5},
            ),
        ):
            with self.subTest(case=name):
                floor_log, _ = self.render(
                    "cereal_box_elevated_floor", **floor_settings
                )
                mount_log, _ = self.render(
                    "cereal_box_elevated_floor",
                    stem="cereal_box_hygrometer_mount",
                    **mount_settings,
                )
                self.assertEqual(joint_line(floor_log), joint_line(mount_log))

        with self.subTest(case="full_width_slots"):
            self.render("cereal_box_elevated_floor", slot_center_spine=0)

        with self.subTest(case="zero_clip_relief"):
            self.render(
                "cereal_box_elevated_floor",
                stem="cereal_box_hygrometer_mount",
                clip_relief=0,
            )

    def test_monitor_lightbar_spacer_configurations(self):
        cases = (
            ("default", {}),
            ("flat_step", {"bevel_drop": 0}),
            ("narrow_single_vent", {"spacer_width": 45, "vent_count": 1}),
        )
        for name, settings in cases:
            with self.subTest(case=name):
                self.render("monitor_lightbar_spacer", **settings)

        # Single polyhedron exports as a convex PolySet when vent_plenum is false
        with self.subTest(case="unvented_solid"):
            source = (
                build.ROOT / "monitor_lightbar_spacer" / "monitor_lightbar_spacer.scad"
            )
            with tempfile.TemporaryDirectory() as directory:
                mesh = Path(directory) / "monitor_lightbar_spacer.stl"
                result = subprocess.run(
                    [
                        *self.openscad,
                        "--hardwarnings",
                        "--export-format",
                        "binstl",
                        "-D",
                        "vent_plenum=false",
                        "-o",
                        str(mesh),
                        str(source),
                    ],
                    cwd=build.ROOT,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.STDOUT,
                    check=False,
                    text=True,
                )
                self.assertEqual(result.returncode, 0, result.stdout)
                facets = list(overhangs.read_facets(mesh))
            closure = overhangs.closure_of(facets)
            self.assertTrue(closure.closed, closure)
            self.assertEqual(closure.degenerate_facets, 0)
            self.assertEqual(
                overhangs.past_limit(overhangs.group_facets(facets)[1]), []
            )

    def test_opengrid_cable_screw_clamp(self):
        self.render("opengrid_cable_screw_clamp", stem="clamp_snap")
        fork_log, _ = self.render("opengrid_cable_screw_clamp", stem="clamp_fork")
        ring_log, _ = self.render("opengrid_cable_screw_clamp", stem="clamp_ring")
        self.assertIn("2-start (6 mm lead)", fork_log)
        self.assertIn("2-start (6 mm lead)", ring_log)

        cases = (
            ("snap_no_lead_in", "clamp_snap", {"mortise_lead_in": 0}),
            ("fork_narrow_gap", "clamp_fork", {"cable_gap": 6}),
            (
                "ring_smooth",
                "clamp_ring",
                {"grip_count": 0, "grip_depth": 0, "outer_chamfer": 0.6},
            ),
        )
        for name, stem, settings in cases:
            with self.subTest(case=name):
                self.render("opengrid_cable_screw_clamp", stem=stem, **settings)

    def test_wallcontrol_tape_holder(self):
        left_log, _ = self.render(
            "wallcontrol_tape_holder", stem="wallcontrol_tape_holder_left"
        )
        right_log, _ = self.render(
            "wallcontrol_tape_holder", stem="wallcontrol_tape_holder_right"
        )
        for prefix in (
            "Dowel bore:",
            "Bracket:",
            "Wall Control hooks:",
            "Captured dowel cut length",
        ):
            left_lines = [line for line in left_log.splitlines() if prefix in line]
            right_lines = [line for line in right_log.splitlines() if prefix in line]
            self.assertEqual(len(left_lines), 1, left_log)
            self.assertEqual(left_lines, right_lines)

        cases = (
            ("dowel_1_2_in", {"dowel_d": 12.7}),
            ("dowel_5_8_in", {"dowel_d": 15.9}),
            ("through_holes", {"captured_ends": "false"}),
            ("solid_web", {"truss_cutout": "false"}),
            ("square_edges", {"bed_chamfer": 0, "top_radius": 0}),
        )
        for name, settings in cases:
            with self.subTest(case=name):
                self.render(
                    "wallcontrol_tape_holder",
                    stem="wallcontrol_tape_holder_left",
                    **settings,
                )


if __name__ == "__main__":
    unittest.main()
