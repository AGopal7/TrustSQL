from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
PROMPT_DIR = ROOT / "results" / "prompts"
OUTPUT_DIR = ROOT / "results" / "generated_sql"

MODEL = "qwen2.5:7b"


def run_model(prompt):
    result = subprocess.run(
        ["ollama", "run", MODEL],
        input=prompt,
        text=True,
        capture_output=True,
    )

    if result.returncode != 0:
        raise RuntimeError(result.stderr)

    output = result.stdout.strip()

    if "```sql" in output:
        output = output.split("```sql", 1)[1]
        output = output.split("```", 1)[0]

    return output.strip()



def run_question(qid):
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    for condition in ["baseline", "trustsql"]:
        prompt_path = PROMPT_DIR / f"{qid}_{condition}.txt"

        if not prompt_path.exists():
            raise FileNotFoundError(f"Missing prompt: {prompt_path}")

        prompt = prompt_path.read_text(encoding="utf-8")

        print(f"\nRunning {qid} - {condition.upper()}")
        print(f"Model: {MODEL}")

        sql = run_model(prompt)

        output_path = OUTPUT_DIR / f"{qid}_{condition}.sql"
        output_path.write_text(sql + "\n", encoding="utf-8")

        print("Generated SQL:")
        print(sql)
        print(f"Saved: {output_path}")


def main():
    qid = sys.argv[1] if len(sys.argv) > 1 else "Q001"
    run_question(qid)


if __name__ == "__main__":
    main()