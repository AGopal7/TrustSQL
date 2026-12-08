from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]

PROMPT_DIR = ROOT / "results" / "prompts"
OUTPUT_DIR = ROOT / "results" / "controlled_sql"

MODEL = "trustsql-qwen-controlled"


def generate_sql(prompt):
    result = subprocess.run(
        ["ollama", "run", MODEL],
        input=prompt,
        text=True,
        capture_output=True,
        timeout=180,
    )

    if result.returncode != 0:
        raise RuntimeError(result.stderr.strip())

    output = result.stdout.strip()

    if "```sql" in output:
        output = output.split("```sql", 1)[1]
        output = output.split("```", 1)[0]

    if not output.strip():
        raise ValueError("Model returned empty SQL")

    return output.strip()


def run_question(qid):
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    for condition in ("baseline", "trustsql"):
        prompt_path = PROMPT_DIR / f"{qid}_{condition}.txt"
        output_path = OUTPUT_DIR / f"{qid}_{condition}.sql"

        if output_path.exists():
            print(f"SKIPPING {output_path.name}")
            continue

        if not prompt_path.exists():
            raise FileNotFoundError(prompt_path)

        prompt = prompt_path.read_text(encoding="utf-8")

        print(f"GENERATING {qid} - {condition}")

        sql = generate_sql(prompt)

        with output_path.open("x", encoding="utf-8") as file:
            file.write(sql + "\n")

        print(f"SAVED: {output_path.name}")


if __name__ == "__main__":
    qid = sys.argv[1] if len(sys.argv) > 1 else "Q001"
    run_question(qid)