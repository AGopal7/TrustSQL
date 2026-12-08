import subprocess
from pathlib import Path


OUTPUT_FILE = Path("prompts/raw_schema.txt")


def get_schema():
    command = [
        "pg_dump",
        "--schema-only",
        "--no-owner",
        "--no-privileges",
        "trustsql",
    ]

    result = subprocess.run(
        command,
        capture_output=True,
        text=True,
        check=True,
    )

    return result.stdout


def main():
    schema = get_schema()

    OUTPUT_FILE.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    OUTPUT_FILE.write_text(
        schema,
        encoding="utf-8"
    )

    print("Raw schema extracted successfully.")
    print(f"Saved: {OUTPUT_FILE}")
    print(f"Characters: {len(schema):,}")


if __name__ == "__main__":
    main()