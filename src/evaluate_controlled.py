import json
import math
import subprocess
import sys
from pathlib import Path
import sqlparse

ROOT = Path(__file__).resolve().parents[1]
GOLD_PATH = ROOT / "benchmark" / "gold_results.json"
SQL_DIR = ROOT / "results" / "controlled_sql"


def execute_sql(sql):
    statements = sqlparse.parse(sql)

    if len(statements) != 1:
        return None, "SQL validation error: Expected exactly one statement"
    try:
        result = subprocess.run(
            [
                "psql",
                "-U",
                "trustsql_reader",
                "trustsql",
                "-X",
                "-A",
                "-t",
                "-F",
                "\t",
                "-P",
                "footer=off",
                "-v",
                "ON_ERROR_STOP=1",
                "-q",
                "-c",
                "BEGIN READ ONLY; SET LOCAL statement_timeout = '25s'; "
                + sql.rstrip().rstrip(";")
                + "; ROLLBACK;",

            ],
            capture_output=True,
            text=True,
            timeout=30,
        )
    except subprocess.TimeoutExpired:
        return None, "SQL execution timeout: exceeded 30 seconds"

    if result.returncode != 0:
        return None, result.stderr.strip()

    return result.stdout.strip(), None

def values_match(actual, expected):
    if actual == expected:
        return True

    if actual is None or expected is None:
        return False

    actual_lines = actual.splitlines()
    expected_lines = expected.splitlines()

    if len(actual_lines) != len(expected_lines):
        return False

    for actual_line, expected_line in zip(actual_lines, expected_lines):
        actual_cells = actual_line.split("\t")
        expected_cells = expected_line.split("\t")

        if len(actual_cells) != len(expected_cells):
            return False

        for a, e in zip(actual_cells, expected_cells):
            if a == e:
                continue

            try:
                a_num = float(a)
                e_num = float(e)
            except ValueError:
                return False

            if not math.isfinite(a_num) or not math.isfinite(e_num):
                return False

            if not math.isclose(
                a_num, e_num, rel_tol=1e-9, abs_tol=1e-9
            ):
                return False

    return True

def get_gold_value(question_id):
    with open(GOLD_PATH, "r", encoding="utf-8") as f:
        rows = json.load(f)

    for row in rows:
        if row["question_id"] == question_id:
            lines = row["gold_result"].strip().splitlines()

            # Remove the column-heading line stored by the original
            # gold-result builder.
            return "\n".join(lines[1:]).strip()

    raise KeyError(f"Unknown question: {question_id}")


def evaluate(question_id, condition):
    sql_path = SQL_DIR / f"{question_id}_{condition}.sql"

    if not sql_path.exists():
        raise FileNotFoundError(sql_path)

    sql = sql_path.read_text(encoding="utf-8").strip()

    actual, error = execute_sql(sql)
    expected = get_gold_value(question_id)

    return {
        "question_id": question_id,
        "condition": condition,
        "sql": sql,
        "expected": expected,
        "actual": actual,
        "match": error is None and values_match(actual, expected),
        "error": error,
    }


def main():
    question_id = sys.argv[1] if len(sys.argv) > 1 else "Q001"

    for condition in ["baseline", "trustsql"]:
        result = evaluate(question_id, condition)

        print()
        print(question_id, "-", condition.upper())
        print("Expected:", result["expected"])
        print("Actual:", result["actual"])
        print("Match:", result["match"])

        if result["error"]:
            print("Error:", result["error"])


if __name__ == "__main__":
    main()