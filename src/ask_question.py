import argparse
import sys

from prompt_builder import baseline_prompt, trustsql_prompt
from run_controlled import generate_sql
from evaluate_controlled import execute_sql


def ask_question(question, execute=False):
    question = question.strip()

    if not question:
        raise ValueError("Question cannot be empty")

    if len(question) > 1000:
        raise ValueError("Question is too long")

    prompts = {
        "baseline": baseline_prompt(question),
        "trustsql": trustsql_prompt(question),
    }

    results = {}

    for condition, prompt in prompts.items():
        print(f"\n{'=' * 50}")
        print(f"{condition.upper()}")
        print("=" * 50)

        generated_sql = generate_sql(prompt)

        if not generated_sql:
            raise ValueError("Model returned empty SQL")

        print("\nGenerated SQL:")
        print(generated_sql)

        result = {
            "sql": generated_sql,
            "actual": None,
            "error": None,
        }

        if execute:
            actual, error = execute_sql(generated_sql)

            result["actual"] = actual
            result["error"] = error

            if error:
                print("\nExecution error:")
                print(error)
            else:
                print("\nQuery result:")
                print(actual)

        results[condition] = result

    return results


def main():
    parser = argparse.ArgumentParser(
        description="Ask TrustSQL a new natural-language question"
    )

    parser.add_argument(
        "question",
        help="Natural-language question about the Olist database",
    )

    parser.add_argument(
        "--execute",
        action="store_true",
        help="Execute generated SQL using restricted read-only access",
    )

    args = parser.parse_args()

    try:
        results = ask_question(
            args.question,
            execute=args.execute,
        )

        if any(result["error"] for result in results.values()):
            sys.exit(1)

    except Exception as error:
        print(f"Error: {error}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()