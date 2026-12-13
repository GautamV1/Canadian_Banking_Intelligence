-- Read-only business analysis. Fixed dates reproduce the project snapshot.
-- Revenue and income are YTD; balance-sheet dates and fiscal quarters are distinct.

-- 01 Asset ranking and Big Six share

WITH bank_assets AS (
    SELECT
        bank,
        measure_value / 1000000.0 AS assets_billions
    FROM analytics.fact_balance_sheet
    WHERE metric_id = '1045'
      AND reporting_date = DATE '2026-09-30'
)

SELECT
    bank,
    ROUND(assets_billions, 2) AS assets_cad_billions,

    RANK() OVER (
        ORDER BY assets_billions DESC
    ) AS asset_rank,

    ROUND(
        assets_billions * 100.0 /
        NULLIF(SUM(assets_billions) OVER (), 0),
        2
    ) AS asset_share_pct

FROM bank_assets
ORDER BY asset_rank;

-- 02 Year-over-year asset growth

WITH asset_history AS (
    SELECT
        bank,
        reporting_date,
        measure_value / 1000000.0 AS assets_billions
    FROM analytics.fact_balance_sheet
    WHERE metric_id = '1045'
      AND reporting_date IN (
          DATE '2025-09-30',
          DATE '2026-09-30'
      )
),

asset_growth AS (
    SELECT
        bank,
        reporting_date,
        assets_billions,
        LAG(assets_billions) OVER (
            PARTITION BY bank
            ORDER BY reporting_date
        ) AS previous_year_assets
    FROM asset_history
)

SELECT
    bank,

    ROUND(previous_year_assets, 2)
        AS assets_2025_billions,

    ROUND(assets_billions, 2)
        AS assets_2026_billions,

    ROUND(assets_billions - previous_year_assets, 2)
        AS absolute_growth_billions,

    ROUND(
        (assets_billions - previous_year_assets)
        * 100.0 /
        NULLIF(previous_year_assets, 0),
        2
    ) AS asset_yoy_growth_pct

FROM asset_growth
WHERE reporting_date = DATE '2026-09-30'
ORDER BY asset_yoy_growth_pct DESC NULLS LAST;

-- 03 Profitability, efficiency and revenue growth

WITH financials AS (
    SELECT
        bank,
        fiscal_year,
        fiscal_quarter,

        MAX(measure_value) FILTER (
            WHERE metric_id = '8535'
        ) AS revenue,

        MAX(measure_value) FILTER (
            WHERE metric_id = '8408'
        ) AS net_interest_income,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1109'
        ) AS net_income,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1284'
        ) AS non_interest_expenses

    FROM analytics.fact_income_statement

    WHERE fiscal_quarter IN (
        'Q3 - 2025',
        'Q3 - 2026'
    )
    AND metric_id IN (
        '8535', '8408', '1109', '1284'
    )

    GROUP BY bank, fiscal_year, fiscal_quarter
),

growth AS (
    SELECT
        *,
        LAG(revenue) OVER (
            PARTITION BY bank
            ORDER BY fiscal_year
        ) AS previous_year_revenue

    FROM financials
)

SELECT
    bank,

    ROUND(revenue / 1000000.0, 2)
        AS revenue_billions,

    ROUND(net_income / 1000000.0, 2)
        AS net_income_billions,

    ROUND(net_interest_income / 1000000.0, 2)
        AS net_interest_billions,

    ROUND(
        (revenue - net_interest_income)
        / 1000000.0, 2
    ) AS non_interest_income_billions,

    ROUND(
        net_income * 100.0 /
        NULLIF(revenue, 0), 2
    ) AS net_profit_margin_pct,

    ROUND(
        non_interest_expenses * 100.0 /
        NULLIF(revenue, 0), 2
    ) AS efficiency_ratio_pct,

    ROUND(
        (revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0), 2
    ) AS revenue_yoy_growth_pct,

    RANK() OVER (
        ORDER BY revenue DESC NULLS LAST
    ) AS revenue_rank

FROM growth

WHERE fiscal_year = 2026
ORDER BY revenue_rank;

-- 04 Lending, deposits and equity

WITH lending AS (
    SELECT
        bank,
        reporting_date,

        SUM(measure_value) FILTER (
            WHERE metric_id IN (
                '2057', '2067', '2310',
                '524', '526', '534', '572',
                '666', '540', '542',
                '608', '2117'
            )
        ) AS total_loans,

        SUM(measure_value) FILTER (
            WHERE metric_id IN (
                '873', '874', '875',
                '876', '877', '878',
                '880', '881', '2202',
                '2339', '616', '618'
            )
        ) AS total_deposits,

        SUM(measure_value) FILTER (
            WHERE metric_id IN (
                '1202', '2225', '2355',
                '2357', '2604', '503'
            )
        ) AS total_equity

    FROM analytics.fact_balance_sheet

    WHERE reporting_date IN (
        DATE '2025-09-30',
        DATE '2026-09-30'
    )

    GROUP BY bank, reporting_date
),

growth AS (
    SELECT
        *,

        LAG(total_loans) OVER (
            PARTITION BY bank
            ORDER BY reporting_date
        ) AS previous_loans,

        LAG(total_deposits) OVER (
            PARTITION BY bank
            ORDER BY reporting_date
        ) AS previous_deposits

    FROM lending
)

SELECT
    bank,

    ROUND(total_loans / 1000000.0, 2)
        AS loans_billions,

    ROUND(total_deposits / 1000000.0, 2)
        AS deposits_billions,

    ROUND(
        total_loans * 100.0 /
        NULLIF(total_deposits, 0), 2
    ) AS loan_to_deposit_pct,

    ROUND(
        (total_loans - previous_loans)
        * 100.0 /
        NULLIF(previous_loans, 0), 2
    ) AS loans_yoy_growth_pct,

    ROUND(
        (total_deposits - previous_deposits)
        * 100.0 /
        NULLIF(previous_deposits, 0), 2
    ) AS deposits_yoy_growth_pct,

    ROUND(total_equity / 1000000.0, 2)
        AS equity_billions

FROM growth

WHERE reporting_date = DATE '2026-09-30'

ORDER BY loan_to_deposit_pct DESC NULLS LAST;

-- 05 Capital adequacy

WITH capital AS (
    SELECT
        bank,
        fiscal_year,
        fiscal_quarter,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1000'
        ) AS cet1_ratio,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1008'
        ) AS tier1_ratio,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1009'
        ) AS total_capital_ratio,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1189'
        ) AS tlac_ratio,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1202'
        ) AS rwa,

        MAX(measure_value) FILTER (
            WHERE metric_id = '1551'
        ) AS cet1_capital

    FROM analytics.fact_capital_adequacy

    WHERE fiscal_quarter = 'Q3 - 2026'

    GROUP BY bank, fiscal_year, fiscal_quarter
)

SELECT
    bank,
    fiscal_quarter,

    ROUND(cet1_ratio, 2) AS cet1_pct,

    ROUND(tier1_ratio, 2) AS tier1_pct,

    ROUND(total_capital_ratio, 2)
        AS total_capital_pct,

    ROUND(tlac_ratio, 2) AS tlac_pct,

    ROUND(rwa / 1000000.0, 2)
        AS rwa_billions,

    ROUND(cet1_capital / 1000000.0, 2)
        AS cet1_capital_billions,

    ROUND(
        cet1_capital * 100.0 /
        NULLIF(rwa, 0), 2
    ) AS calculated_cet1_pct,

    RANK() OVER (
        ORDER BY cet1_ratio DESC NULLS LAST
    ) AS cet1_rank

FROM capital
ORDER BY cet1_rank;

-- 06 Expected credit losses and stage composition

WITH credit_risk AS (
    SELECT
        bank,
        fiscal_year,
        fiscal_quarter,

        MAX(measure_value) FILTER (
            WHERE metric_id = '3019'
        ) AS stage1_ecl,

        MAX(measure_value) FILTER (
            WHERE metric_id = '3038'
        ) AS stage2_ecl,

        MAX(measure_value) FILTER (
            WHERE metric_id = '3057'
        ) AS stage3_ecl,

        MAX(measure_value) FILTER (
            WHERE metric_id = '3201'
        ) AS net_impaired

    FROM analytics.fact_credit_losses

    WHERE fiscal_quarter = 'Q3 - 2026'

    GROUP BY bank, fiscal_year, fiscal_quarter
),

ecl_summary AS (
    SELECT
        *,
        stage1_ecl + stage2_ecl + stage3_ecl
            AS total_ecl
    FROM credit_risk
)

SELECT
    bank,

    ROUND(stage1_ecl / 1000000.0, 2)
        AS stage1_billions,

    ROUND(stage2_ecl / 1000000.0, 2)
        AS stage2_billions,

    ROUND(stage3_ecl / 1000000.0, 2)
        AS stage3_billions,

    ROUND(total_ecl / 1000000.0, 2)
        AS total_ecl_billions,

    ROUND(stage1_ecl * 100.0 /
        NULLIF(total_ecl, 0), 2)
        AS stage1_pct,

    ROUND(stage2_ecl * 100.0 /
        NULLIF(total_ecl, 0), 2)
        AS stage2_pct,

    ROUND(stage3_ecl * 100.0 /
        NULLIF(total_ecl, 0), 2)
        AS stage3_pct,

    ROUND(net_impaired / 1000000.0, 2)
        AS net_impaired_billions,

    RANK() OVER (
        ORDER BY total_ecl DESC NULLS LAST
    ) AS ecl_rank

FROM ecl_summary
ORDER BY ecl_rank;

-- 07 Ten-year asset CAGR

WITH historical_assets AS (
    SELECT
        bank,

        MAX(measure_value) FILTER (
            WHERE reporting_date = DATE '2016-09-30'
        ) AS initial_assets,

        MAX(measure_value) FILTER (
            WHERE reporting_date = DATE '2026-09-30'
        ) AS final_assets

    FROM analytics.fact_balance_sheet

    WHERE metric_id = '1045'
      AND reporting_date IN (
          DATE '2016-09-30',
          DATE '2026-09-30'
      )

    GROUP BY bank
)

SELECT
    bank,

    ROUND(initial_assets / 1000000.0, 2)
        AS assets_2016_billions,

    ROUND(final_assets / 1000000.0, 2)
        AS assets_2026_billions,

    ROUND(
        (final_assets - initial_assets)
        / 1000000.0, 2
    ) AS absolute_growth_billions,

    ROUND(
        (final_assets - initial_assets)
        * 100.0 / NULLIF(initial_assets, 0), 2
    ) AS total_growth_pct,

    ROUND(
        (
            POWER(
                final_assets /
                NULLIF(initial_assets, 0),
                1.0 / 10
            ) - 1
        ) * 100, 2
    ) AS cagr_pct

FROM historical_assets
ORDER BY cagr_pct DESC NULLS LAST;

-- 08 Financial scorecard

SELECT *
FROM analytics.vw_financial_scorecard
ORDER BY asset_rank;

