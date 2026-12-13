-- Run in a dedicated PostgreSQL database. Non-destructive schema setup.

BEGIN;

-- Create raw and analytics schemas and four source tables

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS analytics;


-- 1. Monthly Balance Sheet (M4)

CREATE TABLE IF NOT EXISTS raw.banks_monthly_m4 (
    calendar_year TEXT,
    calendar_month TEXT,
    bank_id TEXT,
    bank_name TEXT,
    bank_name_fr TEXT,
    industry_group TEXT,
    industry_group_fr TEXT,
    return_code TEXT,
    return_title TEXT,
    return_title_fr TEXT,
    metric_id TEXT,
    metric_name TEXT,
    metric_name_fr TEXT,
    inactive_date TEXT,
    measure_value TEXT
);

-- 2. Quarterly Income Statement (P3)

CREATE TABLE IF NOT EXISTS raw.banks_quarterly_p3 (
    fiscal_year TEXT,
    fiscal_quarter TEXT,
    fiscal_quarter_fr TEXT,
    bank_id TEXT,
    bank_name TEXT,
    bank_name_fr TEXT,
    industry_group TEXT,
    industry_group_fr TEXT,
    return_code TEXT,
    return_title TEXT,
    return_title_fr TEXT,
    metric_id TEXT,
    metric_name TEXT,
    metric_name_fr TEXT,
    inactive_date TEXT,
    measure_value TEXT
);

-- 3. Quarterly Capital Adequacy (BA)

CREATE TABLE IF NOT EXISTS raw.banks_quarterly_ba (
    LIKE raw.banks_quarterly_p3 INCLUDING ALL
);

-- 4. Quarterly Credit Losses (E3)

CREATE TABLE IF NOT EXISTS raw.banks_quarterly_e3 (
    LIKE raw.banks_quarterly_p3 INCLUDING ALL
);

-- Big Six bank dimension

CREATE TABLE IF NOT EXISTS analytics.dim_bank (
    bank_id TEXT PRIMARY KEY,
    bank_short_name VARCHAR(30) NOT NULL,
    bank_name VARCHAR(150) NOT NULL
);

INSERT INTO analytics.dim_bank
    (bank_id, bank_short_name, bank_name)
VALUES
    ('27997', 'RBC', 'Royal Bank of Canada'),
    ('27999', 'TD', 'The Toronto-Dominion Bank'),
    ('27998', 'BMO', 'Bank of Montreal'),
    ('28000', 'Scotiabank', 'The Bank of Nova Scotia'),
    ('27996', 'CIBC', 'Canadian Imperial Bank of Commerce'),
    ('28002', 'National Bank', 'National Bank of Canada')
ON CONFLICT (bank_id) DO NOTHING;

COMMIT;
