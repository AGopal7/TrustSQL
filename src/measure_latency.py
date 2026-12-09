import csv
import time
from pathlib import Path

from run_controlled import generate_sql

ROOT = Path(__file__).resolve().parents[1]
PROMPT_DIR = ROOT / "results" / "prompts"
OUTPUT_PATH = ROOT / "results" / "latency_experiment.csv"

QUESTIONS = [
    "Q001",
    "Q011",
    "Q021",
    "Q031",
    "Q041",
    "Q053",
]


def main():
    records = []

    for question_id in QUESTIONS:
        for condition in ("baseline", "trustsql"):
            prompt_path = (
                PROMPT_DIR / f"{question_id}_{condition}.txt"
            )

            prompt = prompt_path.read_text(encoding="utf-8")

            print(f"Measuring {question_id} - {condition}")

            start = time.perf_counter()

            try:
                generate_sql(prompt)
                status = "success"
                error = ""
            except Exception as exc:
                status = "error"
                error = str(exc)

            elapsed = time.perf_counter() - start

            records.append({
                "question_id": question_id,
                "condition": condition,
                "latency_seconds": round(elapsed, 3),
                "status": status,
                "error": error,
            })

            print(f"  {elapsed:.3f} seconds ({status})")

    with OUTPUT_PATH.open(
        "w", newline="", encoding="utf-8"
    ) as file:
        writer = csv.DictWriter(
            file,
            fieldnames=[
                "question_id",
                "condition",
                "latency_seconds",
                "status",
                "error",
            ],
        )
        writer.writeheader()
        writer.writerows(records)

    print(f"\nSaved: {OUTPUT_PATH}")


if __name__ == "__main__":
    main()