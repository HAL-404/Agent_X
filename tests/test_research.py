import hashlib
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


def load_module(name, path):
    spec = spec_from_file_location(name, path)
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


sources = load_module("check_sources", ROOT / "scripts/check_sources.py")
parity = load_module("verify_local_parity", ROOT / "replications/AX-0002/verify_local_parity.py")


class SourceIntegrityTests(unittest.TestCase):
    def test_valid_then_corrupt(self):
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            name = "test paper.pdf"
            pdf = directory / name
            pdf.write_bytes(b"test bytes")
            digest = hashlib.sha256(pdf.read_bytes()).hexdigest()
            (directory / "SHA256SUMS").write_text(f"{digest}  {name}\n")
            self.assertEqual(sources.verify_directory(directory), [name])
            pdf.write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "SHA-256 mismatch"):
                sources.verify_directory(directory)

    def test_unlisted_pdf(self):
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            pdf = directory / "a.pdf"
            pdf.write_bytes(b"a")
            digest = hashlib.sha256(pdf.read_bytes()).hexdigest()
            (directory / "SHA256SUMS").write_text(f"{digest}  a.pdf\n")
            (directory / "unlisted.pdf").write_bytes(b"x")
            with self.assertRaisesRegex(ValueError, "inventory mismatch"):
                sources.verify_directory(directory)


class LocalParityTests(unittest.TestCase):
    def test_complete_finite_domain(self):
        self.assertEqual(parity.check_identity(), {
            "admissible_dual_pairs": 336,
            "candidate_dual_pairs": 2688,
            "lambda_0": 168,
            "lambda_1": 168,
            "ordered_flow_pairs": 42,
            "translated_triangles": 336,
        })

    def test_pairing(self):
        for a in range(8):
            for b in range(8):
                expected = sum(((a >> i) & 1) * ((b >> i) & 1) for i in range(3)) % 2
                self.assertEqual(parity.dot(a, b), expected)


if __name__ == "__main__":
    unittest.main()
