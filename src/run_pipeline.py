import argparse
import sys
from pathlib import Path

from run_controlled import run_question
from evaluate_controlled import evaluate

ROOT = Path(__file__).resolve().parents[1]
PROMPT_DIR = ROOT / "results" / "prompts"
SQL_DIR = ROOT / "results" / "controlled_sql"


def run_pipeline(question_id):
    if not question_id.startswith("Q") or len(question_id) != 4:
        raise ValueError("Question ID must look like Q001")

    for condition in ("baseline", "trustsql"):
        prompt = PROMPT_DIR / f"{question_id}_{condition}.txt"

        if not prompt.exists():
            raise FileNotFoundError(f"Missing prompt: {prompt}")

    print(f"Processing {question_id}")

    run_question(question_id)

    results = []

    for condition in ("baseline", "trustsql"):
        result = evaluate(question_id, condition)
        results.append(result)

        print(f"{condition.upper()}:")
        print(f"  Match: {result['match']}")

        if result["error"]:
            print(f"  Error: {result['error']}")

    return results


def main():
    parser = argparse.ArgumentParser(
        description="Run TrustSQL generation and evaluation"
    )

    parser.add_argument(
        "question_id",
        help="Benchmark question ID, for example Q001"
    )

    args = parser.parse_args()

    try:
        run_pipeline(args.question_id)
    except Exception as error:
        print(f"Pipeline failed: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()