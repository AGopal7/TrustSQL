import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
GOLD_PATH = ROOT / "benchmark" / "gold_results.json"


def normalize_result(value):
    """Normalize database output for comparison."""
    if value is None:
        return None

    return "\n".join(
        line.strip()
        for line in str(value).strip().splitlines()
        if line.strip()
    )


def compare_with_gold(question_id, candidate_result):
    """Compare a candidate result with the frozen gold result."""
    with open(GOLD_PATH, "r", encoding="utf-8") as f:
        gold_rows = json.load(f)

    gold_by_id = {
        row["question_id"]: row
        for row in gold_rows
    }

    if question_id not in gold_by_id:
        raise KeyError(f"Unknown benchmark question: {question_id}")

    gold = gold_by_id[question_id]

    expected = normalize_result(gold["gold_result"])
    actual = normalize_result(candidate_result)

    return {
        "question_id": question_id,
        "expected": expected,
        "actual": actual,
        "match": actual == expected
    }


if __name__ == "__main__":
    with open(GOLD_PATH, "r", encoding="utf-8") as f:
        rows = json.load(f)

    example = rows[0]

    result = compare_with_gold(
        example["question_id"],
        example["gold_result"]
    )

    print("Question:", result["question_id"])
    print("Gold self-check match:", result["match"])
