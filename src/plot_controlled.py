import matplotlib.pyplot as plt
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUTPUT_DIR = ROOT / "results"
OUTPUT_DIR.mkdir(exist_ok=True)

methods = ["Baseline", "TrustSQL"]
accuracy = [50.00, 68.33]

plt.figure(figsize=(7, 5))

bars = plt.bar(
    methods,
    accuracy,
    color=["#64748b", "#2563eb"],
    width=0.5
)

plt.ylabel("Accuracy (%)")
plt.title("TrustSQL vs Baseline: Overall Accuracy")
plt.ylim(0, 100)

for bar, value in zip(bars, accuracy):
    plt.text(
        bar.get_x() + bar.get_width() / 2,
        value + 2,
        f"{value:.2f}%",
        ha="center"
    )

plt.tight_layout()
plt.savefig(OUTPUT_DIR / "controlled_overall_accuracy.png", dpi=300)
plt.close()

print("Saved: results/controlled_overall_accuracy.png")

# Category-level accuracy comparison
categories = [
    "Aggregation\n(n=10)",
    "Basic\n(n=10)",
    "Business Metric\n(n=12)",
    "Joins\n(n=10)",
    "Semantic\n(n=10)",
    "Time\n(n=8)"
]

baseline = [90, 100, 8.33, 30, 40, 37.5]
trustsql = [100, 90, 50, 70, 60, 37.5]

import numpy as np

x = np.arange(len(categories))
width = 0.35

plt.figure(figsize=(11, 6))

plt.bar(
    x - width / 2,
    baseline,
    width,
    label="Baseline",
    color="#64748b"
)

plt.bar(
    x + width / 2,
    trustsql,
    width,
    label="TrustSQL",
    color="#2563eb"
)

plt.xticks(x, categories, rotation=20)
plt.ylabel("Accuracy (%)")
plt.title("Baseline vs TrustSQL: Accuracy by Category")
plt.ylim(0, 110)
plt.legend()
plt.grid(axis="y", linestyle="--", alpha=0.2)
plt.gca().set_axisbelow(True)
ax = plt.gca()

for bar in ax.patches:
    height = bar.get_height()

    ax.annotate(
        f"{height:.1f}%",
        xy=(bar.get_x() + bar.get_width() / 2, height),
        xytext=(0, 4),
        textcoords="offset points",
        ha="center",
        va="bottom",
        fontsize=9
    )
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "controlled_category_accuracy.png", dpi=300)
plt.close()

print("Saved: results/controlled_category_accuracy.png")

# Difficulty-level accuracy comparison
difficulty = ["Easy\n(n=16)", "Medium\n(n=19)", "Hard\n(n=25)"]

baseline_difficulty = [100.0, 57.89, 12.0]
trustsql_difficulty = [93.75, 84.21, 40.0]
x = np.arange(len(difficulty))
width = 0.35

plt.figure(figsize=(8, 5))

plt.bar(
    x - width / 2,
    baseline_difficulty,
    width,
    label="Baseline",
    color="#64748b"
)

plt.bar(
    x + width / 2,
    trustsql_difficulty,
    width,
    label="TrustSQL",
    color="#2563eb"
)

plt.xticks(x, difficulty)
plt.ylabel("Accuracy (%)")
plt.title("Baseline vs TrustSQL: Accuracy by Difficulty")
plt.ylim(0, 110)
plt.grid(axis="y", linestyle="--", alpha=0.2)
plt.gca().set_axisbelow(True)
plt.legend()

# Add percentage labels above difficulty bars
ax = plt.gca()

for bar in ax.patches:
    height = bar.get_height()

    ax.annotate(
        f"{height:.1f}%",
        xy=(bar.get_x() + bar.get_width() / 2, height),
        xytext=(0, 4),
        textcoords="offset points",
        ha="center",
        va="bottom",
        fontsize=9
    )

plt.tight_layout()
plt.savefig(OUTPUT_DIR / "controlled_difficulty_accuracy.png", dpi=300)
plt.close()

print("Saved: results/controlled_difficulty_accuracy.png")
