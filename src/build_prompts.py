from pathlib import Path
import csv

from prompt_builder import baseline_prompt, trustsql_prompt


ROOT = Path(__file__).resolve().parents[1]
QUESTIONS_PATH = ROOT / "benchmark" / "questions.csv"
OUTPUT_DIR = ROOT / "results" / "prompts"


def main():
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    with open(QUESTIONS_PATH, newline="", encoding="utf-8") as f:
        questions = list(csv.DictReader(f))

    if len(questions) != 60:
        raise ValueError(
            f"Expected 60 benchmark questions, found {len(questions)}"
        )

    written = 0

    for row in questions:
        qid = row["question_id"]
        question = row["question"]

        baseline = baseline_prompt(question)
        trustsql = trustsql_prompt(question)

        baseline_path = OUTPUT_DIR / f"{qid}_baseline.txt"
        trustsql_path = OUTPUT_DIR / f"{qid}_trustsql.txt"

        baseline_path.write_text(baseline, encoding="utf-8")
        trustsql_path.write_text(trustsql, encoding="utf-8")

        written += 2

    print(f"Questions processed: {len(questions)}")
    print(f"Prompt files written: {written}")
    print(f"Output directory: {OUTPUT_DIR}")


if __name__ == "__main__":
    main()
