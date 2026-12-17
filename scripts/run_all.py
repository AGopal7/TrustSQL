"""Proposed: evaluate all benchmark questions via the existing pipeline and print a summary.
Existing SQL outputs are reused (run_question skips files that exist)."""
import csv, sys
from math import comb
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from run_pipeline import run_pipeline

def mcnemar_exact(t, b):
    n = t + b
    return min(1.0, 2 * sum(comb(n, k) for k in range(min(t, b) + 1)) / 2 ** n) if n else 1.0

def main():
    qids = [r["question_id"] for r in csv.DictReader(open(ROOT / "benchmark" / "questions.csv"))]
    ok = {"baseline": set(), "trustsql": set()}; errs = {"baseline": 0, "trustsql": 0}; failed = []
    for q in qids:
        try:
            for cond, res in zip(("baseline", "trustsql"), run_pipeline(q)):
                if res["match"]: ok[cond].add(q)
                if res["error"]: errs[cond] += 1
        except Exception as e:  # keep going; report at end
            failed.append((q, str(e)))
    n = len(qids)
    for c in ok: print(f"{c}: {len(ok[c])}/{n} correct, {errs[c]} execution errors")
    t, b = len(ok["trustsql"] - ok["baseline"]), len(ok["baseline"] - ok["trustsql"])
    print(f"discordant: trustsql-only={t}, baseline-only={b}; exact McNemar p={mcnemar_exact(t, b):.4f}")
    for q, e in failed: print("PIPELINE FAILURE", q, e, file=sys.stderr)
    sys.exit(1 if failed else 0)

if __name__ == "__main__":
    main()
