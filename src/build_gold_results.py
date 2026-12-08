import csv
import json
import re
import subprocess
from pathlib import Path


QUESTIONS_FILE = Path("benchmark/questions.csv")
SQL_FILE = Path("benchmark/reference_sql.sql")
OUTPUT_FILE = Path("benchmark/gold_results.json")


def load_questions():
    with QUESTIONS_FILE.open(
        newline="",
        encoding="utf-8"
    ) as f:
        return {
            row["question_id"]: row
            for row in csv.DictReader(f)
        }


def extract_sql_blocks():
    text = SQL_FILE.read_text(encoding="utf-8")

    matches = list(
        re.finditer(
            r"^-- (Q\d{3})\s*$",
            text,
            flags=re.MULTILINE
        )
    )

    blocks = {}

    for i, match in enumerate(matches):
        question_id = match.group(1)

        start = match.end()
        end = (
            matches[i + 1].start()
            if i + 1 < len(matches)
            else len(text)
        )

        block = text[start:end]

        # Remove SQL comment lines.
        sql_lines = [
            line
            for line in block.splitlines()
            if not line.strip().startswith("--")
        ]

        sql = "\n".join(sql_lines).strip()

        # Remove section separators that may occur
        # between question blocks.
        sql = re.sub(
            r"\n\s*\n+",
            "\n",
            sql
        ).strip()

        blocks[question_id] = sql

    return blocks


def execute_sql(sql):
    command = [
        "psql",
        "trustsql",
        "-X",
        "-A",
        "-F",
        "\t",
        "-P",
        "footer=off",
        "-c",
        sql,
    ]

    result = subprocess.run(
        command,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        raise RuntimeError(result.stderr)

    return result.stdout.strip()


def main():
    questions = load_questions()
    sql_blocks = extract_sql_blocks()

    expected_ids = {
        f"Q{i:03d}"
        for i in range(1, 61)
    }

    assert set(questions) == expected_ids, \
        "questions.csv does not contain exactly Q001-Q060"

    assert set(sql_blocks) == expected_ids, \
        "reference_sql.sql does not contain exactly Q001-Q060"

    results = []

    for question_id in sorted(expected_ids):
        print(f"Executing {question_id}...")

        question = questions[question_id]
        sql = sql_blocks[question_id]

        try:
            result = execute_sql(sql)

            results.append({
                "question_id": question_id,
                "question": question["question"],
                "category": question["category"],
                "difficulty": question["difficulty"],
                "semantic_target": question["semantic_target"],
                "reference_sql": sql,
                "gold_result": result,
                "execution_status": "success",
            })

        except Exception as error:
            results.append({
                "question_id": question_id,
                "question": question["question"],
                "category": question["category"],
                "difficulty": question["difficulty"],
                "semantic_target": question["semantic_target"],
                "reference_sql": sql,
                "gold_result": None,
                "execution_status": "error",
                "error": str(error),
            })

    OUTPUT_FILE.write_text(
        json.dumps(
            results,
            indent=2,
            ensure_ascii=False
        ),
        encoding="utf-8"
    )

    successes = sum(
        row["execution_status"] == "success"
        for row in results
    )

    print()
    print(f"Successful: {successes}/60")
    print(f"Saved: {OUTPUT_FILE}")


if __name__ == "__main__":
    main()
