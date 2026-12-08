import sys
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from evaluate_controlled import values_match
from run_pipeline import run_pipeline
from ask_question import ask_question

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

class TestUnseenQuestions(unittest.TestCase):

    def test_empty_question(self):
        with self.assertRaises(ValueError):
            ask_question("   ")

    @patch("ask_question.generate_sql")
    @patch("ask_question.baseline_prompt")
    @patch("ask_question.trustsql_prompt")
    def test_generates_both_conditions(
        self, mock_trustsql, mock_baseline, mock_generate
    ):
        mock_baseline.return_value = "Baseline prompt"
        mock_trustsql.return_value = "TrustSQL prompt"
        mock_generate.return_value = "SELECT COUNT(*) FROM orders;"

        results = ask_question("How many orders exist?")

        self.assertEqual(len(results), 2)
        self.assertIn("baseline", results)
        self.assertIn("trustsql", results)
        self.assertEqual(mock_generate.call_count, 2)

    @patch("ask_question.execute_sql")
    @patch("ask_question.generate_sql")
    @patch("ask_question.baseline_prompt")
    @patch("ask_question.trustsql_prompt")
    def test_execution_errors_are_reported(
        self, mock_trustsql, mock_baseline,
        mock_generate, mock_execute
    ):
        mock_baseline.return_value = "Baseline prompt"
        mock_trustsql.return_value = "TrustSQL prompt"
        mock_generate.return_value = "SELECT invalid_column FROM orders;"
        mock_execute.return_value = (
            None,
            "ERROR: column invalid_column does not exist",
        )

        results = ask_question("Test question", execute=True)

        self.assertIsNotNone(results["baseline"]["error"])
        self.assertIsNotNone(results["trustsql"]["error"])
        self.assertEqual(mock_execute.call_count, 2)

if __name__ == "__main__":
    unittest.main()