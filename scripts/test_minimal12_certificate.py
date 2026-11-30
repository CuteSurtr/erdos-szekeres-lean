"""Check that the formalized literal tables still come from the archived certificate."""
from pathlib import Path
import subprocess
import sys
import unittest


class Minimal12Certificate(unittest.TestCase):
    def test_literal_tables_match_originals(self):
        root = Path(__file__).resolve().parents[1]
        generator = root / "docs/certificates/minimal12/lean_data.py"
        subprocess.run([sys.executable, "-B", str(generator), "--check"], cwd=root, check=True)
