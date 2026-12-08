import csv
import sys
from pathlib import Path

csv.field_size_limit(sys.maxsize)

ROOT = Path(__file__).resolve().parents[1]
PATH = ROOT / "results" / "error_analysis_classified.csv"

classifications = {
    ("Q006", "trustsql"): (
        "incorrect_distinct_counting",
        "Counted distinct review IDs instead of all review records."
    ),
    ("Q017", "baseline"): (
        "incorrect_metric_selection",
        "Used AVG(price) instead of AVG(freight_value); also grouped by order_id."
    ),
        ("Q022", "baseline"): (
        "incomplete_output",
        "Correctly identified SP as the top seller state but omitted the required order-item count of 80342."
    ),
        ("Q025", "baseline"): (
        "incomplete_output",
        "Correctly identified the highest-revenue seller but omitted the required merchandise revenue value."
    ),
        ("Q026", "baseline"): (
        "incorrect_aggregation_granularity",
        "Grouped by order_id and counted distinct order IDs within each group, returning multiple rows of 1 instead of one total count."
    ),
        ("Q026", "trustsql"): (
        "incorrect_aggregation_granularity",
        "Grouped by order_id and counted distinct order IDs within each group, returning multiple rows of 1 instead of one total count."
    ),
        ("Q033", "baseline"): (
        "incorrect_time_dimension",
        "Filtered merchandise revenue using shipping_limit_date instead of orders.order_purchase_timestamp."
    ),
        ("Q034", "baseline"): (
        "incorrect_time_dimension",
        "Filtered merchandise revenue using shipping_limit_date instead of orders.order_purchase_timestamp."
    ),
        ("Q035", "baseline"): (
        "incorrect_temporal_granularity",
        "Grouped by month number without year, combining orders from different years."
    ),
        ("Q036", "baseline"): (
        "incorrect_temporal_granularity",
        "Grouped by month number without year, combining merchandise revenue from different years."
    ),
        ("Q037", "baseline"): (
        "incorrect_aggregation_calculation",
        "Used AVG(1) within monthly groups instead of averaging monthly order counts."
    ),
        ("Q037", "trustsql"): (
        "incomplete_aggregation",
        "Calculated monthly order counts but did not compute their overall average."
    ),
        ("Q039", "baseline"): (
        "incorrect_customer_identity",
        "Counted distinct customer_id values instead of distinct customer_unique_id values."
    ),
        ("Q040", "baseline"): (
        "incorrect_customer_identity",
        "Grouped by customer_id instead of customer_unique_id; also returned per-group counts."
    ),
        ("Q040", "trustsql"): (
        "incorrect_customer_identity",
        "Used customer_id instead of customer_unique_id to identify repeat customers."
    ),
        ("Q041", "baseline"): (
        "incorrect_aov_calculation",
        "Averaged item prices instead of order totals and incorrectly filtered to zero-freight items."
    ),
        ("Q042", "baseline"): (
        "incorrect_aov_calculation",
        "Averaged item price plus freight instead of order-level merchandise totals for 2017."
    ),
        ("Q043", "baseline"): (
        "incorrect_aov_calculation",
        "Averaged item price plus freight instead of order-level merchandise totals for 2018."
    ),
        ("Q046", "baseline"): (
        "incorrect_filtering",
        "Did not explicitly filter order_status to delivered when calculating the late-delivery percentage."
    ),
        ("Q047", "trustsql"): (
        "incorrect_aov_calculation",
        "Used AVG(item price) instead of calculating merchandise totals per order before averaging by customer state."
    ),
        ("Q048", "trustsql"): (
        "incorrect_aov_calculation",
        "Calculated average item price by English product category instead of order-level merchandise value."
    ),
        ("Q049", "baseline"): (
        "incorrect_aggregation_granularity",
        "Averaged individual item prices for delivered orders instead of first aggregating merchandise value per order."
    ),
        ("Q050", "baseline"): (
        "incorrect_time_unit",
        "Calculated average delivery duration in hours instead of days; also omitted the delivered-status filter."
    ),
        ("Q052", "baseline"): (
        "incorrect_customer_identity",
        "Counted distinct customer_id values instead of underlying customers identified by customer_unique_id."
    ),
        ("Q052", "trustsql"): (
        "incorrect_filtering",
        "Restricted orders to delivered and in progress statuses even though the question did not request this filter."
    ),
        ("Q053", "baseline"): (
        "incorrect_aov_calculation",
        "Calculated average item price instead of average merchandise value per order."
    ),
        ("Q057", "baseline"): (
        "incorrect_aggregation_granularity",
        "Averaged individual freight charges instead of averaging total freight per order."
    ),
        ("Q057", "trustsql"): (
        "incorrect_aggregation_granularity",
        "Joined orders but still averaged item-level freight charges rather than order-level freight totals."
    ),
        ("Q011", "baseline"): (
        "incorrect_aggregation_granularity",
        "Grouped merchandise revenue by order_id instead of calculating one overall revenue total."
    ),
        ("Q058", "baseline"): (
        "incorrect_geographic_dimension",
        "Grouped sales by seller_state instead of customer_state, as required by the reference SQL."
    ),
        ("Q059", "baseline"): (
        "join_fanout",
        "Joined order_items and order_payments before aggregation, multiplying rows and inflating monetary totals."
    ),
        ("Q017", "trustsql"): (
        "incorrect_aggregation_granularity",
        "Used the correct freight metric but grouped by order_id instead of returning one overall average."
    )
}

with PATH.open(newline="", encoding="utf-8") as file:
    reader = csv.DictReader(file)
    fields = reader.fieldnames
    rows = list(reader)

updated = 0

for row in rows:
    key = (row["question_id"], row["condition"])

    if key in classifications:
        category, notes = classifications[key]
        row["error_category"] = category
        row["analysis_notes"] = notes
        updated += 1

with PATH.open("w", newline="", encoding="utf-8") as file:
    writer = csv.DictWriter(file, fieldnames=fields)
    writer.writeheader()
    writer.writerows(rows)

print(f"Classifications recorded: {updated}")
print(f"Total records: {len(rows)}")