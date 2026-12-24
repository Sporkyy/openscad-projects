# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: 2026 Todd Sayre
"""Run separately from the Python-only suite because these tests launch OpenSCAD."""

import io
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

    def render(self, part, **settings):
        source = build.ROOT / part / f"{part}.scad"
        overrides = [
            arg for key, value in settings.items() for arg in ("-D", f"{key}={value}")
        ]
        with tempfile.TemporaryDirectory() as directory:
            mesh = Path(directory) / f"{part}.stl"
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
                    build.run_export(command, part)
            except build.BuildError as error:
                self.fail(f"{error}\n{log.getvalue()}")
            facets = list(overhangs.read_facets(mesh))
        closure = overhangs.closure_of(facets)
        self.assertTrue(closure.closed, closure)
        self.assertEqual(closure.degenerate_facets, 0)
        self.assertFalse(overhangs.past_limit(overhangs.group_facets(facets)[1]))
        return log.getvalue(), facets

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


if __name__ == "__main__":
    unittest.main()
