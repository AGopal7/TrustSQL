import csv
import math
from evaluate_generated import evaluate


def values_match(expected, actual):
    if actual is None:
        return False

    expected_rows = expected.strip().splitlines()
    actual_rows = actual.strip().splitlines()

    if len(expected_rows) != len(actual_rows):
        return False

    for expected_row, actual_row in zip(expected_rows, actual_rows):
        expected_cols = expected_row.split("\t")
        actual_cols = actual_row.split("\t")

        if len(expected_cols) != len(actual_cols):
            return False

        for expected_value, actual_value in zip(expected_cols, actual_cols):
            if expected_value == actual_value:
                continue

            try:
                if math.isclose(
                    float(expected_value),
                    float(actual_value),
                    rel_tol=1e-9,
                    abs_tol=1e-9
                ):
                    continue
            except ValueError:
                pass

            return False

    return True


def main():
    with open("benchmark/questions.csv", newline="") as file:
        questions = list(csv.DictReader(file))


    scores = {"baseline": 0, "trustsql": 0}
    category_scores = {}
    difficulty_scores = {}

    for question in questions:
        qid = question["question_id"]

        for condition in scores:
            result = evaluate(qid, condition)

            correct = (
                result["error"] is None
                and values_match(
                    result["expected"],
                    result["actual"]
                )
            )

            if correct:
                scores[condition] += 1
            category = question["category"]
            difficulty = question["difficulty"]

            category_scores.setdefault(category, {"baseline": 0, "trustsql": 0})
            difficulty_scores.setdefault(difficulty, {"baseline": 0, "trustsql": 0})

            if correct:
                category_scores[category][condition] += 1
                difficulty_scores[difficulty][condition] += 1

            if correct and not result["match"]:
                print(f"PRECISION CORRECTION: {qid} {condition}")

    print("\nFINAL VALIDATION RESULTS")

    total = len(questions)

    for condition, correct in scores.items():
        accuracy = 100 * correct / total
        print(f"{condition}: {correct}/{total} ({accuracy:.2f}%)")
    print("\nCATEGORY RESULTS")

    for category, counts in sorted(category_scores.items()):
        total_category = sum(
            q["category"] == category for q in questions
        )

        print(
            f"{category}: "
            f"Baseline {counts['baseline']}/{total_category}, "
            f"TrustSQL {counts['trustsql']}/{total_category}"
        )

    print("\nDIFFICULTY RESULTS")

    for difficulty, counts in sorted(difficulty_scores.items()):
        total_difficulty = sum(
            q["difficulty"] == difficulty for q in questions
        )

        print(
            f"{difficulty}: "
            f"Baseline {counts['baseline']}/{total_difficulty}, "
            f"TrustSQL {counts['trustsql']}/{total_difficulty}"
        )


if __name__ == "__main__":
    main()
