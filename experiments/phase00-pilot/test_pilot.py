from __future__ import annotations

import importlib.util
import unittest
from pathlib import Path

from checker import CertificateError, check
from translator import UnsupportedSubset, translate

ROOT = Path(__file__).resolve().parent
SOURCE_PATH = ROOT / "increment.py"


class PilotTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.source = SOURCE_PATH.read_text(encoding="utf-8")
        spec = importlib.util.spec_from_file_location("pilot_increment", SOURCE_PATH)
        if spec is None or spec.loader is None:
            raise RuntimeError("could not load pilot source")
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        cls.increment = staticmethod(module.increment)

    def test_rejects_source_outside_the_pilot_subset(self) -> None:
        unsupported = self.source.replace("type(x) is int", "isinstance(x, int)")
        with self.assertRaises(UnsupportedSubset):
            translate(unsupported)

    def test_candidate_certificate_is_accepted(self) -> None:
        check(self.source, translate(self.source))

    def test_tampered_rule_is_rejected(self) -> None:
        certificate = translate(self.source)
        certificate["steps"][2]["rule"] = "UNSAFE-ANYTHING"
        with self.assertRaises(CertificateError):
            check(self.source, certificate)

    def test_changed_source_is_rejected(self) -> None:
        certificate = translate(self.source)
        changed = self.source.replace("x + 1", "x * 1")
        with self.assertRaises(CertificateError):
            check(changed, certificate)

    def test_integer_input_returns_increment(self) -> None:
        self.assertEqual(self.increment(41), 42)

    def test_non_integer_input_raises_type_error(self) -> None:
        with self.assertRaisesRegex(TypeError, "increment expects an int"):
            self.increment("41")

    def test_bool_is_not_accepted_as_exact_int(self) -> None:
        with self.assertRaisesRegex(TypeError, "increment expects an int"):
            self.increment(True)

    def test_shadowed_type_global_violates_environment_precondition(self) -> None:
        namespace = self.increment.__globals__
        sentinel = object()
        previous = namespace.get("type", sentinel)
        namespace["type"] = lambda _value: False
        try:
            with self.assertRaisesRegex(TypeError, "increment expects an int"):
                self.increment(41)
        finally:
            if previous is sentinel:
                del namespace["type"]
            else:
                namespace["type"] = previous


if __name__ == "__main__":
    unittest.main()
