"""Regression tests for source boundaries, reconstructed reforms and generation."""
import json
import unittest

from gen_lean import MODULES, utf8_splice_diff
from parse_corpus import ROOT, OUT, build, timeline, validate


class CorpusTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.states = {s["year"]: s["provisions"] for s in build()}

    def test_reproducible(self):
        self.assertEqual({p.stem for p in OUT.glob("*.json")}, set(map(str, self.states)))
        for s in build():
            self.assertEqual(s, json.loads((OUT / f"{s['year']}.json").read_text(encoding="utf-8")))

    def test_reforms(self):
        for before, after, changed in [(1860, 1866, {"a4", "a67"}), (1866, 1898, {"a37", "a87"})]:
            a, b = self.states[before], self.states[after]
            self.assertEqual({k for k in a if a[k] != b[k]}, changed)
        for key in ("a4", "a67"):
            self.assertIn("hasta 1866", self.states[1860][key])
            for year in (1866, 1898):
                self.assertNotIn("hasta 1866", self.states[year][key])
        self.assertIn("treinta y tres mil", self.states[1898]["a37"])
        self.assertIn("Ocho ministros", self.states[1898]["a87"])
        self.assertNotIn("Trabajo y Seguridad Social", self.states[1898]["a67"])
        self.assertIn("Trabajo y Seguridad Social", self.states[1957]["a67"])

    def test_boundaries(self):
        self.assertNotIn("Dada en la sala", self.states[1853]["a107"])
        self.assertNotIn("Sala de sesiones", self.states[1860]["a110"])
        self.assertTrue(self.states[1949]["a103"].endswith("leyes de la Nación."))
        self.assertIn("30 de abril de 1952", self.states[1949]["dt1949_6"])
        self.assertNotIn("Capiulo", str(self.states[1957]))
        self.assertTrue(self.states[1994]["t11"].startswith("Undécimo."))
        self.assertTrue(self.states[1994]["a82"].startswith("Artículo 82.-"))

    def test_missing_key_rejected(self):
        damaged = self.states[1994].copy()
        del damaged["a14_bis"]
        with self.assertRaises(ValueError):
            validate(1994, damaged)

    def test_generated_coverage(self):
        states = timeline()
        self.assertEqual(states[1956]["provisions"], self.states[1898])
        self.assertEqual([y for y, s in states.items() if "a14_bis" in s["provisions"]], [1957, 1994])
        files = {p.stem: p for p in (ROOT / "ArgLean/Const").glob("*.lean")}
        self.assertEqual(set(files), {m for m, _ in MODULES})
        code = "\n".join(p.read_text(encoding="utf-8") for p in files.values())
        keys = set().union(*(s.keys() for s in self.states.values()))
        for key in keys:
            for suffix in ("ok", "accounted", "snapshots"):
                self.assertIn(f"theorem {key}_{suffix} :", code)
        self.assertEqual(code.count("by decide +kernel"), len(keys) * 3)

    def test_utf8_splice(self):
        for old, new in [("año", "aúo"), ("éste", "ĩste"), ("", "á"), ("Ñ", ""), ("ley", "ley")]:
            pos, remove, add = utf8_splice_diff(old, new)
            raw = old.encode()
            end = pos + len(remove.encode())
            self.assertEqual(raw[pos:end], remove.encode())
            self.assertEqual(raw[:pos] + add.encode() + raw[end:], new.encode())


if __name__ == "__main__":
    unittest.main()
