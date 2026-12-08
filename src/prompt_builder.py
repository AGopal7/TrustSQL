from pathlib import Path
import yaml


ROOT = Path(__file__).resolve().parents[1]

RAW_SCHEMA_PATH = ROOT / "prompts" / "raw_schema.txt"
SEMANTIC_SCHEMA_PATH = ROOT / "semantic" / "schema.yaml"
METRICS_PATH = ROOT / "semantic" / "metrics.yaml"


def load_text(path):
    return Path(path).read_text(encoding="utf-8")


def load_yaml(path):
    with open(path, "r", encoding="utf-8") as f:
        return yaml.safe_load(f)


def baseline_prompt(question):
    """Prompt using only the raw database schema."""
    raw_schema = load_text(RAW_SCHEMA_PATH)

    return f"""You are an expert PostgreSQL analyst.

Convert the user's natural-language question into a single valid PostgreSQL
SELECT query.

Rules:
- Use only tables and columns present in the database schema.
- Do not invent columns or tables.
- Return SQL only.
- Do not include markdown fences.
- Do not explain the query.

DATABASE SCHEMA:
{raw_schema}

QUESTION:
{question}

SQL:
"""


def trustsql_prompt(question):
    """Prompt using raw schema plus TrustSQL semantic context."""
    raw_schema = load_text(RAW_SCHEMA_PATH)
    semantic_schema = load_yaml(SEMANTIC_SCHEMA_PATH)
    metrics = load_yaml(METRICS_PATH)

    return f"""You are an expert PostgreSQL analyst.

Convert the user's natural-language question into a single valid PostgreSQL
SELECT query.

Rules:
- Use only tables and columns present in the database schema.
- Respect the relationships, metrics, and business rules in the semantic
  context.
- Do not invent columns or tables.
- Return SQL only.
- Do not include markdown fences.
- Do not explain the query.

DATABASE SCHEMA:
{raw_schema}

SEMANTIC SCHEMA:
{yaml.safe_dump(semantic_schema, sort_keys=False)}

METRICS AND BUSINESS RULES:
{yaml.safe_dump(metrics, sort_keys=False)}

QUESTION:
{question}

SQL:
"""


if __name__ == "__main__":
    question = "What is the average order value?"

    print("========== BASELINE ==========")
    print(baseline_prompt(question))

    print("\n========== TRUSTSQL ==========")
    print(trustsql_prompt(question))
