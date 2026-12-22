import importlib.util
from pathlib import Path
import unittest

path = Path(__file__).resolve().parents[1] / "replications/AX-0002/global_solver.py"
spec = importlib.util.spec_from_file_location("global_solver", path)
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)


class GlobalCoverTests(unittest.TestCase):
    def test_solver_consistent(self):
        # x + y = 1, y = 0
        self.assertEqual(g.solve_binary([0b111, 0b010], 2), 1)

    def test_solver_inconsistent(self):
        # x = 0, x = 1
        self.assertIsNone(g.solve_binary([0b01, 0b11], 1))

    def test_bad_flow_rejected(self):
        n, edges = g.FIXTURES["K4"]
        with self.assertRaisesRegex(ValueError, "conservation"):
            g.make_cover(n, edges, [1] * len(edges))

    def test_every_fixture_has_valid_certificate(self):
        for name, (n, edges) in g.FIXTURES.items():
            with self.subTest(graph=name):
                flow = next(g.find_flows(n, edges))
                for reverse in (False, True):
                    cycles = g.make_cover(n, edges, flow, reverse)
                    g.verify_cover(n, edges, cycles)

    def test_incomplete_and_repeated_certificates_rejected(self):
        n, edges = g.FIXTURES["triple_parallel"]
        cycles = g.make_cover(n, edges, next(g.find_flows(n, edges)))
        with self.assertRaisesRegex(ValueError, "exactly twice"):
            g.verify_cover(n, edges, cycles[:-1])
        with self.assertRaisesRegex(ValueError, "repeated edge"):
            g.verify_cover(n, edges, [(0, 0)])


if __name__ == "__main__":
    unittest.main()
