import sys
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from evaluate_controlled import values_match
from run_pipeline import run_pipeline


class TestSQLComparison(unittest.TestCase):

    def test_exact_match(self):
        self.assertTrue(values_match("99441", "99441"))

    def test_numerical_tolerance(self):
        self.assertTrue(
            values_match("13591643.70001419", "13591643.70001420")
        )

    def test_incorrect_result(self):
        self.assertFalse(values_match("100", "200"))

    def test_different_row_counts(self):
        self.assertFalse(values_match("1\n2", "1"))

    def test_different_column_counts(self):
        self.assertFalse(values_match("1\t2", "1"))

    def test_text_mismatch(self):
        self.assertFalse(values_match("SP", "RJ"))

    def test_missing_result(self):
        self.assertFalse(values_match(None, "99441"))


class TestPipeline(unittest.TestCase):

    def test_invalid_question_id(self):
        with self.assertRaises(ValueError):
            run_pipeline("INVALID")

    @patch("run_pipeline.evaluate")
    @patch("run_pipeline.run_question")
    def test_existing_sql_pipeline(self, mock_run, mock_evaluate):
        mock_evaluate.return_value = {
            "match": True,
            "error": None,
        }

        results = run_pipeline("Q001")

        mock_run.assert_called_once_with("Q001")
        self.assertEqual(len(results), 2)
        self.assertTrue(all(r["match"] for r in results))


if __name__ == "__main__":
    unittest.main()