import csv
from pathlib import Path

from evaluate_generated import evaluate
from validate_results import values_match


ROOT = Path(__file__).resolve().parents[1]

QUESTIONS_PATH = ROOT / "benchmark" / "questions.csv"
OUTPUT_PATH = ROOT / "results" / "error_analysis.csv"


def main():
    with open(QUESTIONS_PATH, newline="", encoding="utf-8") as file:
        questions = list(csv.DictReader(file))

    records = []

    for question in questions:
        qid = question["question_id"]

        for condition in ("baseline", "trustsql"):
            result = evaluate(qid, condition)

            if result["error"] is not None:
                continue

            if values_match(result["expected"], result["actual"]):
                continue

            records.append({
                "question_id": qid,
                "condition": condition,
                "category": question["category"],
                "difficulty": question["difficulty"],
                "question": question["question"],
                "generated_sql": result["sql"],
                "expected": result["expected"],
                "actual": result["actual"],
                "error_category": "",
                "analysis_notes": ""
            })

    OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)

    with open(OUTPUT_PATH, "w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(
            file,
            fieldnames=[
                "question_id",
                "condition",
                "category",
                "difficulty",
                "question",
                "generated_sql",
                "expected",
                "actual",
                "error_category",
                "analysis_notes"
            ]
        )

        writer.writeheader()
        writer.writerows(records)

    print(f"Saved: {OUTPUT_PATH}")
    print(f"Incorrect executable queries: {len(records)}")


if __name__ == "__main__":
    main()