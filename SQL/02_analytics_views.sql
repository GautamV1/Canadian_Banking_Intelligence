-- Run after setup and original CSV import.
-- Quarterly numeric metric IDs normalized for original CSVs; alphanumeric IDs preserved.
-- Existing KPI formulas and snapshot dates retained.

BEGIN;

-- Monthly balance sheet: final restored-data transformation

CREATE OR REPLACE VIEW analytics.fact_balance_sheet AS

SELECT
    b.bank_id,
    b.bank_short_name AS bank,
    b.bank_name,

    CASE
        WHEN TRIM(r.calendar_month)
            ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
        THEN TO_DATE(
            TRIM(r.calendar_month), 'YYYY-MM-DD'
        )

        WHEN TRIM(r.calendar_month)
            ~ '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
        THEN TO_DATE(
            TRIM(r.calendar_month), 'DD-MM-YYYY'
        )

        ELSE NULL::DATE
    END AS reporting_date,

    TRIM(r.calendar_year)::INTEGER
        AS reporting_year,

    CASE
        WHEN TRIM(r.metric_id) ~ '^[0-9]+$'
        THEN TRIM(r.metric_id)::NUMERIC::TEXT
        ELSE TRIM(r.metric_id)
    END AS metric_id,

    TRIM(r.metric_name) AS metric_name,

    CASE
        WHEN TRIM(r.measure_value)
            ~ '^[+-]?[0-9]+(\.[0-9]+)?$'
        THEN TRIM(r.measure_value)::NUMERIC
        ELSE NULL::NUMERIC
    END AS measure_value

FROM raw.banks_monthly_m4 r

JOIN analytics.dim_bank b
    ON TRIM(r.bank_id) = b.bank_id

WHERE TRIM(r.calendar_year) ~ '^[0-9]{4}$';

-- Quarterly income statement

CREATE OR REPLACE VIEW analytics.fact_income_statement AS
SELECT
    b.bank_id,
    b.bank_short_name AS bank,
    b.bank_name,

    CAST(TRIM(r.fiscal_year) AS INTEGER)
        AS fiscal_year,

    TRIM(r.fiscal_quarter) AS fiscal_quarter,

    CASE
        WHEN TRIM(r.metric_id) ~ '^[0-9]+$'
        THEN TRIM(r.metric_id)::NUMERIC::TEXT
        ELSE TRIM(r.metric_id)
    END AS metric_id,
    TRIM(r.metric_name) AS metric_name,

    CASE
        WHEN TRIM(r.measure_value)
             ~ '^[+-]?[0-9]+(\.[0-9]+)?$'
        THEN CAST(TRIM(r.measure_value) AS NUMERIC)
        ELSE NULL
    END AS measure_value

FROM raw.banks_quarterly_p3 r

INNER JOIN analytics.dim_bank b
    ON TRIM(r.bank_id) = b.bank_id

WHERE TRIM(r.fiscal_year) ~ '^[0-9]{4}$';

-- Quarterly capital adequacy

CREATE OR REPLACE VIEW analytics.fact_capital_adequacy AS
SELECT
    b.bank_id,
    b.bank_short_name AS bank,
    b.bank_name,

    CAST(TRIM(r.fiscal_year) AS INTEGER)
        AS fiscal_year,

    TRIM(r.fiscal_quarter) AS fiscal_quarter,
    CASE
        WHEN TRIM(r.metric_id) ~ '^[0-9]+$'
        THEN TRIM(r.metric_id)::NUMERIC::TEXT
        ELSE TRIM(r.metric_id)
    END AS metric_id,
    TRIM(r.metric_name) AS metric_name,

    CASE
        WHEN TRIM(r.measure_value)
             ~ '^[+-]?[0-9]+(\.[0-9]+)?$'
        THEN CAST(TRIM(r.measure_value) AS NUMERIC)
        ELSE NULL
    END AS measure_value

FROM raw.banks_quarterly_ba r

INNER JOIN analytics.dim_bank b
    ON TRIM(r.bank_id) = b.bank_id

WHERE TRIM(r.fiscal_year) ~ '^[0-9]{4}$';

-- Quarterly credit losses

CREATE OR REPLACE VIEW analytics.fact_credit_losses AS
SELECT
    b.bank_id,
    b.bank_short_name AS bank,
    b.bank_name,

    CAST(TRIM(r.fiscal_year) AS INTEGER)
        AS fiscal_year,

    TRIM(r.fiscal_quarter) AS fiscal_quarter,
    CASE
        WHEN TRIM(r.metric_id) ~ '^[0-9]+$'
        THEN TRIM(r.metric_id)::NUMERIC::TEXT
        ELSE TRIM(r.metric_id)
    END AS metric_id,
    TRIM(r.metric_name) AS metric_name,

    CASE
        WHEN TRIM(r.measure_value)
             ~ '^[+-]?[0-9]+(\.[0-9]+)?$'
        THEN CAST(TRIM(r.measure_value) AS NUMERIC)
        ELSE NULL
    END AS measure_value

FROM raw.banks_quarterly_e3 r

INNER JOIN analytics.dim_bank b
    ON TRIM(r.bank_id) = b.bank_id

WHERE TRIM(r.fiscal_year) ~ '^[0-9]{4}$';

-- Financial scorecard: September 2026 balance sheet and Q3 FY2026 snapshot

CREATE OR REPLACE VIEW analytics.vw_financial_scorecard AS

WITH balance AS (
    SELECT
        bank_id,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1045'
        ) AS assets,

        SUM(measure_value) FILTER (
            WHERE metric_id IN (
                '2057','2067','2310','524',
                '526','534','572','666',
                '540','542','608','2117'
            )
        ) AS loans,

        SUM(measure_value) FILTER (
            WHERE metric_id IN (
                '873','874','875','876',
                '877','878','880','881',
                '2202','2339','616','618'
            )
        ) AS deposits

    FROM analytics.fact_balance_sheet
    WHERE reporting_date = DATE '2026-09-30'
    GROUP BY bank_id
),

income AS (
    SELECT
        bank_id,

        MAX(measure_value) FILTER (
            WHERE metric_id = '8535'
        ) AS revenue,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1109'
        ) AS net_income,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1284'
        ) AS expenses

    FROM analytics.fact_income_statement
    WHERE fiscal_quarter = 'Q3 - 2026'
    GROUP BY bank_id
),

capital AS (
    SELECT
        bank_id,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1000'
        ) AS cet1_ratio,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1202'
        ) AS rwa

    FROM analytics.fact_capital_adequacy
    WHERE fiscal_quarter = 'Q3 - 2026'
    GROUP BY bank_id
),

credit AS (
    SELECT
        bank_id,

        CASE WHEN COUNT(DISTINCT metric_id) = 3
        THEN SUM(measure_value)
        END AS total_ecl

    FROM analytics.fact_credit_losses
    WHERE fiscal_quarter = 'Q3 - 2026'
      AND metric_id IN ('3019','3038','3057')
    GROUP BY bank_id
)

SELECT
    d.bank_short_name AS bank,

    DATE '2026-09-30' AS balance_sheet_date,
    'Q3 - 2026'::TEXT AS fiscal_quarter,

    ROUND(b.assets / 1000000.0, 2)
        AS assets_billions,

    ROUND(i.revenue / 1000000.0, 2)
        AS revenue_billions,

    ROUND(i.net_income / 1000000.0, 2)
        AS net_income_billions,

    ROUND(b.loans / 1000000.0, 2)
        AS loans_billions,

    ROUND(b.deposits / 1000000.0, 2)
        AS deposits_billions,

    ROUND(i.net_income * 100.0 /
        NULLIF(i.revenue, 0), 2)
        AS net_profit_margin_pct,

    ROUND(i.expenses * 100.0 /
        NULLIF(i.revenue, 0), 2)
        AS efficiency_ratio_pct,

    ROUND(b.loans * 100.0 /
        NULLIF(b.deposits, 0), 2)
        AS loan_to_deposit_pct,

    ROUND(c.cet1_ratio, 2)
        AS cet1_pct,

    ROUND(c.rwa / 1000000.0, 2)
        AS rwa_billions,

    ROUND(e.total_ecl / 1000000.0, 2)
        AS ecl_billions,

    ROUND(b.assets * 100.0 /
        NULLIF(SUM(b.assets) OVER (), 0), 2)
        AS asset_share_pct,

    RANK() OVER (
        ORDER BY b.assets DESC NULLS LAST
    ) AS asset_rank

FROM analytics.dim_bank d

LEFT JOIN balance b ON d.bank_id = b.bank_id
LEFT JOIN income i ON d.bank_id = i.bank_id
LEFT JOIN capital c ON d.bank_id = c.bank_id
LEFT JOIN credit e ON d.bank_id = e.bank_id;

COMMIT;
