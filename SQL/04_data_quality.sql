-- Read-only validation. Counts are expected for the project source snapshot.
-- Completeness means non-NULL measure values, not independently verified accuracy.

-- Raw record counts

SELECT 'Balance Sheet' AS dataset,
       COUNT(*) AS total_records
FROM raw.banks_monthly_m4

UNION ALL

SELECT 'Income Statement', COUNT(*)
FROM raw.banks_quarterly_p3

UNION ALL

SELECT 'Capital Adequacy', COUNT(*)
FROM raw.banks_quarterly_ba

UNION ALL

SELECT 'Credit Losses', COUNT(*)
FROM raw.banks_quarterly_e3;

-- Analytical completeness by dataset

WITH all_records AS (

    SELECT 'Balance Sheet' AS dataset,
           bank_id, measure_value
    FROM analytics.fact_balance_sheet

    UNION ALL

    SELECT 'Income Statement',
           bank_id, measure_value
    FROM analytics.fact_income_statement

    UNION ALL

    SELECT 'Capital Adequacy',
           bank_id, measure_value
    FROM analytics.fact_capital_adequacy

    UNION ALL

    SELECT 'Credit Losses',
           bank_id, measure_value
    FROM analytics.fact_credit_losses
)

SELECT
    dataset,
    COUNT(*) AS total_records,
    COUNT(DISTINCT bank_id) AS total_banks,
    COUNT(*) FILTER (
        WHERE measure_value IS NULL
    ) AS missing_values,
    ROUND(
        COUNT(measure_value) * 100.0
        / COUNT(*), 2
    ) AS completeness_pct

FROM all_records
GROUP BY dataset
ORDER BY dataset;

-- Duplicate groups at analytical grain

SELECT
    'Balance Sheet' AS dataset,
    COUNT(*) AS duplicate_groups
FROM (
    SELECT bank_id, reporting_date, metric_id
    FROM analytics.fact_balance_sheet
    GROUP BY bank_id, reporting_date, metric_id
    HAVING COUNT(*) > 1
) d

UNION ALL

SELECT
    'Income Statement',
    COUNT(*)
FROM (
    SELECT bank_id, fiscal_year,
           fiscal_quarter, metric_id
    FROM analytics.fact_income_statement
    GROUP BY bank_id, fiscal_year,
             fiscal_quarter, metric_id
    HAVING COUNT(*) > 1
) d

UNION ALL

SELECT
    'Capital Adequacy',
    COUNT(*)
FROM (
    SELECT bank_id, fiscal_year,
           fiscal_quarter, metric_id
    FROM analytics.fact_capital_adequacy
    GROUP BY bank_id, fiscal_year,
             fiscal_quarter, metric_id
    HAVING COUNT(*) > 1
) d

UNION ALL

SELECT
    'Credit Losses',
    COUNT(*)
FROM (
    SELECT bank_id, fiscal_year,
           fiscal_quarter, metric_id
    FROM analytics.fact_credit_losses
    GROUP BY bank_id, fiscal_year,
             fiscal_quarter, metric_id
    HAVING COUNT(*) > 1
) d;

-- Balance sheet historical coverage

SELECT
    bank,
    COUNT(*) AS total_records,
    MIN(reporting_date) AS earliest_date,
    MAX(reporting_date) AS latest_date,

    COUNT(DISTINCT reporting_date)
        AS months_available,

    COUNT(*) FILTER (
        WHERE reporting_date IS NULL
    ) AS invalid_dates,

    COUNT(*) FILTER (
        WHERE measure_value IS NULL
    ) AS missing_values

FROM analytics.fact_balance_sheet
GROUP BY bank
ORDER BY bank;

-- Missing values by quarterly metric

SELECT
    'Income Statement' AS dataset,
    metric_id,
    metric_name,
    COUNT(*) AS missing_records
FROM analytics.fact_income_statement
WHERE measure_value IS NULL
GROUP BY metric_id, metric_name

UNION ALL

SELECT
    'Capital Adequacy',
    metric_id,
    metric_name,
    COUNT(*)
FROM analytics.fact_capital_adequacy
WHERE measure_value IS NULL
GROUP BY metric_id, metric_name

ORDER BY missing_records DESC;

-- Scorecard reconciliation

SELECT
    COUNT(*) AS total_banks,

    COUNT(DISTINCT bank) AS unique_banks,

    COUNT(*) - COUNT(DISTINCT bank)
        AS duplicate_banks,

    COUNT(*) FILTER (
        WHERE assets_billions IS NULL
           OR revenue_billions IS NULL
           OR net_income_billions IS NULL
           OR loans_billions IS NULL
           OR deposits_billions IS NULL
           OR cet1_pct IS NULL
           OR ecl_billions IS NULL
           OR net_profit_margin_pct IS NULL
           OR efficiency_ratio_pct IS NULL
           OR loan_to_deposit_pct IS NULL
           OR rwa_billions IS NULL
    ) AS banks_with_missing_kpis,

    ROUND(SUM(asset_share_pct), 2)
        AS total_asset_share_pct,

    ROUND(SUM(assets_billions), 2)
        AS combined_assets_billions,

    ROUND(SUM(revenue_billions), 2)
        AS combined_revenue_billions,

    ROUND(SUM(net_income_billions), 2)
        AS combined_net_income_billions

FROM analytics.vw_financial_scorecard;

