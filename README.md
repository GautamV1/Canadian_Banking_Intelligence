
# Canadian Banking Intelligence

### Financial Analytics | Business Intelligence | Risk Analytics | Competitive Benchmarking

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-025E8C?style=for-the-badge)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-F2C811?style=for-the-badge)
![Power Query](https://img.shields.io/badge/Power%20Query-217346?style=for-the-badge)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)

---

## Executive Summary

Canadian Banking Intelligence is a comprehensive financial analytics and business intelligence project developed to evaluate the financial performance, profitability, historical growth, lending activities, capital adequacy, and credit risk of Canada's Big Six banks.

The project leverages publicly available regulatory financial data published by the Office of the Superintendent of Financial Institutions (OSFI), combining PostgreSQL, advanced SQL, Power Query, DAX, Python, and Microsoft Power BI to transform complex financial datasets into meaningful and actionable business insights.

The solution processes approximately 2.39 million raw financial records and provides five interactive Power BI dashboard pages for executive reporting, financial analysis, risk assessment, and competitive benchmarking.

This independent portfolio project demonstrates practical expertise in data analytics, database management, financial intelligence, data quality validation, business intelligence, and analytical problem-solving.

---

## Project Highlights

| Metric | Result |
|---|---:|
| Raw financial records | 2,389,060 |
| Analytical records | 453,349 |
| Financial value completeness | 99.84% |
| Historical balance sheet coverage | January 1996 – September 2026 |
| Historical coverage | 30+ years |
| Canadian banks analyzed | 6 |
| Regulatory datasets | 4 |
| Interactive Power BI dashboard pages | 5 |
| Additional analytical records recovered | 155,224 |
| Database platform | PostgreSQL |
| Reporting platform | Microsoft Power BI |

---

## Table of Contents

- [Why This Project?](#1-why-this-project)
- [Business Problem](#2-business-problem)
- [Project Objectives](#3-project-objectives)
- [Proposed Solution](#4-proposed-solution)
- [Project Architecture](#5-project-architecture)
- [Data Sources](#6-data-sources)
- [Financial Institutions](#7-financial-institutions-analyzed)
- [Technology Stack](#8-technology-stack)
- [Database Design](#9-database-design)
- [Data Cleaning and Transformation](#10-data-cleaning-and-transformation)
- [Advanced SQL Implementation](#11-advanced-sql-implementation)
- [Financial KPIs](#12-financial-kpis)
- [Power BI Dashboard Showcase](#13-power-bi-dashboard-showcase)
- [Challenges and Solutions](#14-challenges-faced-and-solutions-implemented)
- [Data Quality and Validation](#15-data-quality-and-validation)
- [Financial Scorecard](#16-financial-scorecard)
- [Key Business Findings](#17-key-business-findings)
- [Business Recommendations](#18-business-recommendations)
- [Business Value](#19-business-value)
- [Repository Structure](#20-repository-structure)
- [Project Reproduction](#21-how-to-reproduce-the-project)
- [Limitations](#22-project-limitations)
- [Future Enhancements](#23-future-enhancements)
- [Skills Demonstrated](#24-skills-demonstrated)
- [Conclusion](#25-conclusion)
- [Author](#author)

---

## 1. Why This Project?

The financial services industry relies heavily on data-driven decision-making. Banks generate enormous volumes of financial information covering assets, liabilities, profitability, lending activities, regulatory capital, and credit exposure.

However, raw regulatory financial datasets are often difficult to interpret without appropriate analytical tools, financial knowledge, and structured data preparation.

I selected this project because it combines real-world financial analysis with modern data analytics and business intelligence technologies.

The Canadian banking sector provides an opportunity to investigate how major financial institutions differ in terms of financial scale, profitability, growth, capital strength, lending strategies, and credit exposure.

Rather than working with a small, pre-cleaned or synthetic dataset, I selected large-scale publicly available regulatory data to gain practical experience in:

- Handling millions of financial records.
- Working with complex relational datasets.
- Performing advanced SQL analysis.
- Understanding financial statements and banking KPIs.
- Resolving real-world data quality problems.
- Developing interactive business intelligence dashboards.
- Communicating technical findings to business stakeholders.

The project was designed to demonstrate both technical capabilities and business understanding within the financial services domain.

---

## 2. Business Problem

Financial analysts, executives, and business managers require reliable information to assess banking performance, identify financial trends, compare competitors, and understand potential financial risks.

However, regulatory banking information presents several analytical challenges:

- Financial information is distributed across multiple datasets.
- Monthly and quarterly reporting periods differ.
- Large datasets are difficult to manage using traditional spreadsheets.
- Financial metrics are represented using technical identifiers.
- Historical data requires extensive preparation before analysis.
- Missing values can affect financial calculations.
- Inconsistent formats can introduce reporting errors.
- Comparing institutions requires standardized analytical methodologies.
- Manual financial reporting is time-consuming and difficult to reproduce.

Without a structured analytical solution, identifying meaningful financial trends and comparing major banking institutions requires considerable manual effort.

### Key Business Questions

The project addresses the following business questions:

1. Which Canadian bank has the largest asset base?
2. Which bank generates the highest revenue and net income?
3. How have banking assets grown historically?
4. How do the Big Six banks compare in profitability?
5. Which institutions have the highest loan-to-deposit ratios?
6. How do banks compare in capital adequacy?
7. Which banks report the highest absolute expected credit losses?
8. What percentage of combined Big Six assets belongs to each institution?
9. Does financial scale necessarily translate into higher profitability?
10. How can regulatory financial data support competitive benchmarking?

---

## 3. Project Objectives

The primary objective was to develop a comprehensive financial analytics solution capable of converting complex regulatory banking information into structured business intelligence.

### Technical Objectives

- Store large-scale financial datasets in PostgreSQL.
- Develop structured raw and analytical database schemas.
- Standardize financial metric identifiers and reporting dates.
- Identify missing values and duplicate observations.
- Develop reusable analytical SQL views.
- Implement advanced SQL financial calculations.
- Validate selected financial KPIs across SQL and Power BI.
- Build an interactive Power BI reporting solution.

### Business Objectives

- Evaluate financial performance across Canada's Big Six banks.
- Identify historical financial growth trends.
- Compare profitability and revenue generation.
- Analyze lending activities and deposit funding.
- Assess reported capital adequacy and credit exposure.
- Develop a consolidated financial scorecard.
- Present meaningful business insights through interactive dashboards.

---

## 4. Proposed Solution

The solution consists of two complementary analytical workflows that use the same regulatory financial data sources.

### PostgreSQL Financial Analytics

PostgreSQL was selected to provide a structured and scalable relational database environment for financial data storage, transformation, validation, and analysis.

The PostgreSQL workflow includes:

- Raw financial data ingestion.
- Database schema development.
- Financial metric normalization.
- Date standardization.
- Data type conversion.
- Bank dimension modelling.
- Analytical view development.
- Data quality validation.
- Financial KPI calculations.
- Historical growth analysis.
- Competitive benchmarking.
- Financial scorecard generation.

### Power BI Business Intelligence

Microsoft Power BI was selected to transform financial information into accessible visual insights for business users.

The Power BI workflow includes:

- Regulatory CSV ingestion.
- Power Query transformations.
- Data modelling and relationships.
- DAX measure development.
- Financial KPI calculations.
- Interactive slicers and filters.
- Dynamic metric selection.
- Conditional formatting.
- Historical trend visualization.
- Executive reporting.
- Competitive intelligence.

Selected financial indicators were independently calculated in PostgreSQL and compared against Power BI results to improve confidence in reporting consistency.

---

## 5. Project Architecture

![Project Architecture](Screenshots/Architecture_Diagram.png)

### Analytical Workflow

```mermaid
flowchart TD
    A["OSFI Regulatory Banking Data"] --> B["Raw CSV Files"]

    B --> C["PostgreSQL"]
    B --> D["Power Query"]

    C --> E["Raw Database Schema"]
    E --> F["Data Cleaning and Normalization"]
    F --> G["Analytics Schema"]
    G --> H["Advanced SQL Analysis"]
    H --> I["Financial Scorecard"]

    D --> J["Power BI Data Model"]
    J --> K["DAX Measures"]
    K --> L["Five Interactive Dashboards"]

    I --> M["Financial KPI Reconciliation"]
    L --> M

    M --> N["Business Insights and Competitive Intelligence"]
```

### Architecture Explanation

The project uses a dual analytical architecture.

PostgreSQL provides independent database storage, SQL analysis, data transformation, and data quality validation.

Power BI independently imports the regulatory CSV datasets and uses Power Query and DAX for interactive financial reporting.

Both workflows use the same underlying regulatory data sources, allowing selected financial results to be compared across platforms.

Power BI is not directly connected to PostgreSQL in the current implementation. Direct database integration represents a potential future enhancement.

---

## 6. Data Sources

This project uses publicly available Canadian regulatory banking data published by the Office of the Superintendent of Financial Institutions (OSFI) through the Government of Canada's Open Government Portal.

### Official Data Source

[Government of Canada Open Government Portal — Banks](https://open.canada.ca/data/en/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de)

[Office of the Superintendent of Financial Institutions — Official Website](https://www.osfi-bsif.gc.ca/)

### Datasets Used

| Dataset | Frequency | Raw Records | Download |
|---|---|---:|---|
| M4 — Consolidated Balance Sheet | Monthly | 1,577,294 | [Download CSV](https://open.canada.ca/data/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de/resource/d0f6040e-671c-4301-a235-e9e7ba164604/download/banks_monthly_m4.csv) |
| P3 — Consolidated Statement of Income | Quarterly | 356,239 | [Download CSV](https://open.canada.ca/data/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de/resource/027ee7f8-4b87-45cd-a10f-f95d3a5d4e09/download/banks_quarterly_p3.csv) |
| BA — Basel III Capital Adequacy Reporting | Quarterly | 306,388 | [Download CSV](https://open.canada.ca/data/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de/resource/fe7617f7-a676-4966-aae3-c4cfbab4b935/download/banks_quarterly_ba.csv) |
| E3 — Allowances for Expected Credit Losses | Quarterly | 149,139 | [Download CSV](https://open.canada.ca/data/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de/resource/1f86e088-7d29-49c2-94de-ddbfe6559725/download/banks_quarterly_e3.csv) |
| **Total** | | **2,389,060** | |

### Supporting Resources

- [Official Banking Data Dictionary — Excel](https://open.canada.ca/data/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de/resource/52af898b-9901-4239-b130-3aa25e5b3f14/download/data-dictionary-banks.xlsx)
- [Official Banking Dataset User Manual — PDF](https://open.canada.ca/data/dataset/91ed76b4-a1a2-4f87-9c4c-59cd64f7a9de/resource/fdb8db54-44e3-4380-990a-a28e49c384d4/download/banks-user-manual.pdf)

### Purpose of Each Dataset

| Dataset | Analytical Purpose |
|---|---|
| M4 | Assets, liabilities, loans, deposits, equity, and historical growth |
| P3 | Revenue, net income, expenses, and profitability |
| BA | Capital adequacy, regulatory capital, and risk-weighted assets |
| E3 | Credit exposure and expected credit losses |

These datasets were selected because they provide complementary information about financial performance, banking operations, regulatory capital, and credit exposure.

The original CSV files are not included in this repository because of their large file sizes. They can be downloaded directly from the official sources above.

The reported record counts correspond to the dataset snapshot used during project development. Current downloads may contain additional or revised observations because the source datasets are periodically updated.

---

## 7. Financial Institutions Analyzed

The project focuses on Canada's Big Six banks.

| Financial Institution | Abbreviation | Regulatory Bank ID |
|---|---|---|
| Royal Bank of Canada | RBC | 27997 |
| Toronto-Dominion Bank | TD | 27999 |
| Bank of Montreal | BMO | 27998 |
| Bank of Nova Scotia | Scotiabank | 28000 |
| Canadian Imperial Bank of Commerce | CIBC | 27996 |
| National Bank of Canada | National Bank | 28002 |

These institutions were selected to provide a focused peer-group comparison of major Canadian financial institutions.

---

## 8. Technology Stack

| Technology | Application |
|---|---|
| PostgreSQL | Relational database storage and financial analytics |
| SQL | Data transformations, aggregations, rankings, and calculations |
| Microsoft Power BI | Interactive financial reporting |
| Power Query | Data preparation and transformation |
| DAX | Dynamic financial measures and KPIs |
| Python | Source file inspection, record counting, and data recovery support |
| pgAdmin | PostgreSQL database administration |
| GitHub | Version control, project hosting, and technical documentation |

### Why PostgreSQL?

PostgreSQL was selected because the project involves millions of financial records that require structured storage, repeatable transformations, and advanced analytical queries.

Its capabilities supported:

- Large-scale relational data management.
- Complex financial aggregations.
- Window functions and analytical queries.
- Reusable database views.
- Transaction-based data recovery.
- Data integrity and validation.
- Independent financial KPI calculations.

### Why Power BI?

Power BI was selected because it provides interactive reporting capabilities that allow business users to explore financial information without manually writing SQL queries.

Its capabilities supported:

- Interactive financial dashboards.
- Dynamic DAX calculations.
- Data modelling.
- Historical trend analysis.
- Cross-bank comparisons.
- Executive-level reporting.

---

## 9. Database Design

The PostgreSQL database was organized into two schemas to separate original financial information from analytical transformations.

### Raw Schema

The raw schema stores the regulatory financial datasets.

| Table | Description |
|---|---|
| raw.banks_monthly_m4 | Monthly consolidated balance sheet |
| raw.banks_quarterly_p3 | Quarterly income statement |
| raw.banks_quarterly_ba | Quarterly capital adequacy |
| raw.banks_quarterly_e3 | Quarterly expected credit losses |

### Analytics Schema

The analytics schema contains structured financial views and a standardized bank dimension.

| Database Object | Description |
|---|---|
| analytics.dim_bank | Standardized bank identifiers and institution names |
| analytics.fact_balance_sheet | Historical monthly balance sheet analysis |
| analytics.fact_income_statement | Revenue, expenses, and profitability |
| analytics.fact_capital_adequacy | Regulatory capital and risk indicators |
| analytics.fact_credit_losses | Expected credit loss analysis |
| analytics.vw_financial_scorecard | Consolidated financial benchmarking |

The analytical views allow financial transformations to be reused without repeating the same data preparation logic across multiple queries.

### Data Modelling Approach

The analytical structure separates financial observations according to their reporting frequency and business purpose.

The standardized bank dimension enables consistent institution-level analysis across the four financial datasets.

In Power BI, relationships and reporting-period filters support dynamic financial calculations and cross-bank analysis.

---

## 10. Data Cleaning and Transformation

Data preparation was a critical component of this project because regulatory financial data contains numerous reporting fields, financial identifiers, and historical observations.

The following transformations were implemented:

- Standardized bank identifiers and institution names.
- Filtered analytical datasets to Canada's Big Six banks.
- Converted financial values from text to numeric data types.
- Standardized reporting dates.
- Normalized financial metric identifiers.
- Removed incorrectly imported CSV header records.
- Identified duplicate financial observations.
- Detected missing and non-numeric financial values.
- Preserved unavailable observations as NULL.
- Separated monthly and quarterly reporting periods.
- Converted monetary measures into CAD billions for reporting.
- Developed reusable analytical views.

Missing values were not automatically replaced with zero because a missing financial observation does not necessarily indicate a zero financial balance.

This approach supports more reliable financial interpretation and avoids introducing artificial values into the analysis.

---

## 11. Advanced SQL Implementation

The project demonstrates intermediate and advanced SQL techniques applied to real-world financial analysis.

### SQL Concepts Used

- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- LAG()
- Conditional Aggregation
- Aggregate FILTER Clauses
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- CASE Expressions
- NULLIF
- Regular Expressions
- Date Functions
- Database Views
- Numeric Type Conversion
- Transactions
- Staging Tables
- Data Quality Validation

### Example 1 — Competitive Asset Ranking

```sql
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
```

This query calculates each institution's asset ranking and percentage share of combined Big Six assets.

### Example 2 — Historical Asset Growth

```sql
WITH asset_history AS (
    SELECT
        bank,
        reporting_date,
        measure_value AS total_assets
    FROM analytics.fact_balance_sheet
    WHERE metric_id = '1045'
      AND reporting_date IN (
          DATE '2025-09-30',
          DATE '2026-09-30'
      )
),

growth AS (
    SELECT
        bank,
        reporting_date,
        total_assets,

        LAG(total_assets) OVER (
            PARTITION BY bank
            ORDER BY reporting_date
        ) AS previous_assets

    FROM asset_history
)

SELECT
    bank,
    reporting_date,

    ROUND(
        (total_assets - previous_assets) * 100.0 /
        NULLIF(previous_assets, 0),
        2
    ) AS asset_yoy_growth_pct

FROM growth
WHERE reporting_date = DATE '2026-09-30'

ORDER BY asset_yoy_growth_pct DESC NULLS LAST;
```

This query evaluates year-over-year asset growth using historical financial observations and window functions.

### Example 3 — Duplicate Detection

```sql
SELECT
    bank_id,
    reporting_date,
    metric_id,
    COUNT(*) AS duplicate_count

FROM analytics.fact_balance_sheet

GROUP BY
    bank_id,
    reporting_date,
    metric_id

HAVING COUNT(*) > 1;
```

This query identifies duplicate financial observations at the bank, reporting date, and metric level.

### Example 4 — Data Completeness

```sql
SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE measure_value IS NULL
    ) AS missing_values,

    ROUND(
        COUNT(measure_value) * 100.0 /
        NULLIF(COUNT(*), 0),
        2
    ) AS completeness_pct

FROM analytics.fact_income_statement;
```

This query calculates financial value completeness by comparing non-null financial observations against total analytical records.

### Example 5 — Consolidated Financial Scorecard

```sql
SELECT
    bank,
    assets_billions,
    revenue_billions,
    net_income_billions,
    loans_billions,
    deposits_billions,
    loan_to_deposit_pct,
    cet1_pct,
    ecl_billions,
    asset_share_pct,
    asset_rank

FROM analytics.vw_financial_scorecard

ORDER BY asset_rank;
```

The financial scorecard consolidates selected banking indicators into a single reusable analytical output.

---

## 12. Financial KPIs

The project evaluates banking performance across five major analytical categories.

### Executive Performance

- Total Assets
- Total Revenue
- Net Income
- Big Six Asset Share
- Asset Ranking
- CET1 Capital Ratio

### Financial Performance

- Net Interest Income
- Non-Interest Income
- Net Profit Margin
- Efficiency Ratio
- Revenue Growth
- Financial Performance Ranking

### Lending and Deposits

- Total Loans
- Total Deposits
- Total Equity
- Loan-to-Deposit Ratio
- Year-over-Year Loan Growth
- Year-over-Year Deposit Growth

### Capital Adequacy and Credit Risk

- Common Equity Tier 1 Ratio (CET1)
- Tier 1 Capital Ratio
- Total Capital Ratio
- Total Loss-Absorbing Capacity (TLAC)
- Risk-Weighted Assets
- Stage 1 Expected Credit Losses
- Stage 2 Expected Credit Losses
- Stage 3 Expected Credit Losses
- Total Expected Credit Losses

### Competitive Intelligence

- Asset Share
- Asset Ranking
- Revenue Ranking
- Profitability Comparison
- Historical Asset Growth
- Compound Annual Growth Rate (CAGR)

### Selected KPI Definitions

| KPI | Calculation |
|---|---|
| Net Profit Margin | Net Income / Revenue × 100 |
| Efficiency Ratio | Selected Non-Interest Expenses / Revenue × 100 |
| Loan-to-Deposit Ratio | Selected Total Loans / Selected Total Deposits × 100 |
| Asset Share | Individual Bank Assets / Combined Big Six Assets × 100 |
| YoY Growth | (Current Value − Previous Year Value) / Previous Year Value × 100 |
| CAGR | ((Ending Value / Beginning Value) ^ (1 / Years) − 1) × 100 |
| Total ECL | Stage 1 + Stage 2 + Stage 3 Expected Credit Losses |

The financial calculations use selected regulatory line items and the project's analytical definitions.

---

## 13. Power BI Dashboard Showcase

The Power BI report consists of five interactive dashboard pages designed to support executive reporting, financial analysis, lending assessment, risk monitoring, and competitive benchmarking.

### Download the Power BI Report

[Canadian Banking Intelligence — Power BI File](Power_BI/Canadian_Banking_Intelligence.pbix)

---

### Dashboard 01 — Executive Overview

![Executive Overview](Screenshots/01_Executive_Overview.png)

#### Business Objective

Provide a consolidated overview of an institution's financial position, historical growth, and competitive standing.

#### Key Features

- Total assets.
- Revenue.
- Net income.
- Big Six asset share.
- Asset ranking.
- CET1 capital ratio.
- Historical asset growth.
- Asset distribution.
- Executive financial insights.
- Interactive bank and reporting-period filters.

#### Business Value

Allows business users to quickly assess financial scale and identify how an institution compares with its major competitors.

---

### Dashboard 02 — Financial Performance

![Financial Performance](Screenshots/02_Financial_Performance.png)

#### Business Objective

Evaluate revenue generation, profitability, financial growth, and operational performance across major Canadian banks.

#### Key Features

- Revenue analysis.
- Net income analysis.
- Net interest income.
- Profitability ratios.
- Efficiency ratio.
- Historical financial performance.
- Year-over-year growth.
- Comparative financial analysis.

#### Business Value

Supports identification of differences in profitability, revenue generation, and financial performance across institutions.

---

### Dashboard 03 — Loans and Deposits

![Loans and Deposits](Screenshots/03_Loans_and_Deposits.png)

#### Business Objective

Analyze lending activities, deposit funding, equity, and the relationship between loans and deposits.

#### Key Features

- Total loans.
- Total deposits.
- Loan-to-deposit ratio.
- Historical lending trends.
- Deposit distribution.
- Total equity.
- Cross-bank lending comparisons.
- Bank-level financial insights.

#### Business Value

Provides visibility into differences in lending activities and deposit funding across the analyzed financial institutions.

---

### Dashboard 04 — Risk Analytics

![Risk Analytics](Screenshots/04_Risk_Analytics.png)

#### Business Objective

Evaluate reported regulatory capital adequacy and credit exposure across financial institutions.

#### Key Features

- CET1 capital ratio.
- Tier 1 capital ratio.
- Total capital ratio.
- Risk-weighted assets.
- Expected credit losses.
- Credit loss stage analysis.
- Capital adequacy comparisons.
- Financial risk indicators.

#### Business Value

Supports comparative assessment of reported capital strength and credit exposure.

---

### Dashboard 05 — Competitor Intelligence

![Competitor Intelligence](Screenshots/05_Competitor_Intelligence.png)

#### Business Objective

Benchmark Canada's Big Six banks and identify differences in financial scale, profitability, lending, and capital strength.

#### Key Features

- Dynamic financial metric selection.
- Competitive rankings.
- Asset share analysis.
- Cross-bank financial comparisons.
- Conditional formatting.
- Financial scorecard.
- Interactive competitor benchmarking.

#### Business Value

Enables business users to compare institutions across multiple financial dimensions and identify areas requiring further investigation.

---

### Dashboard Interactivity

The Power BI report incorporates:

- Interactive slicers.
- Dynamic DAX measures.
- Bank and reporting-period filters.
- Field parameters.
- Dynamic metric switching.
- Conditional formatting.
- KPI cards.
- Historical trend charts.
- Page navigation.
- Reset-filter bookmarks.
- Context-sensitive financial insights.
- Interactive competitor comparisons.

These features enable users to investigate financial performance without manually querying the underlying datasets.

---

## 14. Challenges Faced and Solutions Implemented

One of the most significant aspects of this project was resolving real-world data quality and analytical challenges encountered during development.

### Challenge 1 — Excel Row Limit and Historical Data Loss

#### Problem

The original monthly balance sheet CSV contained more than 1.57 million financial records.

During development, an Excel-processed version was discovered to contain approximately 1.05 million records because of Excel's worksheet row limit.

This resulted in incomplete historical data and reduced the available coverage for long-term financial analysis.

#### Solution

- Inspected original CSV record counts using Python.
- Identified discrepancies between the original and processed datasets.
- Located the complete original financial dataset.
- Created a PostgreSQL staging table.
- Imported the complete source CSV.
- Validated record counts and historical reporting dates.
- Checked for duplicate observations.
- Created a backup of the existing database table.
- Restored the complete dataset using a controlled database transaction.

#### Results

| Metric | Before Recovery | After Recovery |
|---|---:|---:|
| Raw balance sheet records | 1,048,575 | 1,577,294 |
| Big Six analytical balance sheet records | 144,246 | 299,470 |
| Historical months available per bank | 168 | 369 |
| Historical coverage | October 2012 – September 2026 | January 1996 – September 2026 |

A total of 528,719 additional raw balance sheet records were restored, including 155,224 additional analytical records associated with the Big Six banks.

#### Key Learning

Large financial datasets should be processed using appropriate database and programmatic tools rather than relying exclusively on spreadsheet applications.

Source record count validation is essential before conducting financial analysis.

---

### Challenge 2 — Inconsistent Date Formats

#### Problem

The original and spreadsheet-processed datasets contained different date formats:

- YYYY-MM-DD
- DD-MM-YYYY

This created inconsistencies during date conversion and historical analysis.

#### Solution

Implemented conditional SQL transformations to recognize both supported formats and convert them into a standardized PostgreSQL DATE data type.

#### Example

```sql
CASE
    WHEN TRIM(calendar_month)
         ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
    THEN TO_DATE(
        TRIM(calendar_month),
        'YYYY-MM-DD'
    )

    WHEN TRIM(calendar_month)
         ~ '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
    THEN TO_DATE(
        TRIM(calendar_month),
        'DD-MM-YYYY'
    )

    ELSE NULL
END AS reporting_date
```

#### Result

Standardized historical reporting dates and improved consistency in financial comparisons.

---

### Challenge 3 — Financial Metric Identifier Inconsistency

#### Problem

Some original regulatory metric identifiers contained leading zeros that were removed during spreadsheet processing.

For example:

- Original identifier: 0487
- Processed identifier: 487

This could cause financial metric filters to exclude relevant observations.

#### Solution

Implemented SQL-based metric identifier normalization while preserving non-numeric identifiers.

```sql
CASE
    WHEN TRIM(metric_id) ~ '^[0-9]+$'
    THEN TRIM(metric_id)::NUMERIC::TEXT

    ELSE TRIM(metric_id)
END AS metric_id
```

#### Result

Improved consistency when identifying financial metrics across different representations of the source datasets.

---

### Challenge 4 — Missing Financial Values

#### Problem

Some income statement and capital adequacy observations contained missing financial values.

Automatically replacing missing values with zero could produce misleading financial calculations.

#### Solution

- Identified missing financial values using SQL.
- Compared missing-value counts against original CSV files.
- Preserved unavailable observations as NULL.
- Used NULLIF to prevent division-by-zero errors.
- Documented financial value completeness.

#### Result

The analytical datasets achieved approximately 99.84% non-null financial value completeness.

---

### Challenge 5 — CSV Header Rows Imported as Data

#### Problem

A CSV header record was incorrectly imported into each of the three quarterly financial tables.

These records contained column labels instead of valid financial observations.

#### Solution

- Detected invalid fiscal-year records.
- Identified the incorrectly imported header rows.
- Removed only the identified header records using a controlled transaction.
- Revalidated raw table record counts.
- Retained the original financial observations.

#### Result

Improved raw table consistency without modifying valid financial records.

---

### Challenge 6 — Different Reporting Frequencies

#### Problem

Balance sheet information is reported monthly, while income statements, capital adequacy, and expected credit loss information are reported quarterly.

Combining these datasets without controlling reporting periods could create misleading financial comparisons.

#### Solution

- Maintained separate analytical views for monthly and quarterly data.
- Standardized reporting-period fields.
- Used explicit reporting dates for balance sheet calculations.
- Used fiscal-quarter filters for quarterly calculations.
- Developed a consolidated financial scorecard for selected reporting periods.

#### Result

A structured financial comparison combining the September 2026 balance sheet snapshot with Q3 2026 fiscal financial indicators.

---

### Challenge 7 — Financial KPI Consistency

#### Problem

Financial metrics calculated independently in PostgreSQL and Power BI could differ because of inconsistent units, filters, or aggregation methods.

#### Solution

- Standardized monetary reporting units.
- Identified relevant regulatory financial metric identifiers.
- Developed reusable financial calculation logic.
- Compared SQL financial scorecard results against selected dashboard KPIs.
- Verified selected results after restoring the original balance sheet dataset.

#### Result

Improved confidence in the consistency of selected financial indicators across both analytical workflows.

---

### Challenge 8 — Presenting Complex Financial Information

#### Problem

Displaying numerous financial metrics in a single dashboard could overwhelm business users and make financial interpretation difficult.

#### Solution

Organized the report into five specialized dashboard pages, each addressing a specific business objective.

Implemented interactive filters, KPI cards, dynamic metric selection, financial rankings, historical visualizations, and contextual insights.

#### Result

A structured and interactive financial reporting experience that supports both high-level executive analysis and more detailed financial investigation.

---

## 15. Data Quality and Validation

Data quality checks were performed throughout development to evaluate completeness, duplicate observations, historical coverage, and selected financial consistency.

### Final Analytical Data Quality Results

| Dataset | Total Records | Missing Values | Completeness |
|---|---:|---:|---:|
| Balance Sheet | 299,470 | 0 | 100.00% |
| Income Statement | 54,882 | 317 | 99.42% |
| Capital Adequacy | 71,703 | 429 | 99.40% |
| Credit Losses | 27,294 | 0 | 100.00% |
| **Total** | **453,349** | **746** | **99.84%** |

### Validation Techniques

- Original CSV record count verification.
- PostgreSQL raw table reconciliation.
- Analytical record count verification.
- Duplicate group detection.
- Missing-value analysis.
- Numeric value validation.
- Financial metric normalization.
- Historical date range validation.
- Bank-level record distribution checks.
- Source missing-value count reconciliation.
- Selected SQL and Power BI KPI comparisons.

### Data Quality Interpretation

The 99.84% completeness rate represents the proportion of analytical records containing a non-null financial measure.

It should not be interpreted as a guarantee of overall financial accuracy.

The missing-value counts identified in the income statement and capital adequacy datasets matched the corresponding counts in the original source CSV files for the selected banks.

A complete record-by-record financial value audit was outside the scope of this portfolio project.

---

## 16. Financial Scorecard

The following financial results represent the project's September 2026 balance sheet snapshot and selected Q3 2026 fiscal financial indicators.

All monetary values are expressed in CAD billions unless otherwise specified.

### Financial Performance Comparison

| Bank | Assets | Revenue | Net Income | Asset Share | Asset Rank |
|---|---:|---:|---:|---:|---:|
| RBC | 2,836.71 | 50.95 | 17.32 | 28.08% | 1 |
| TD | 2,175.47 | 41.64 | 12.91 | 21.54% | 2 |
| BMO | 1,607.18 | 27.08 | 6.87 | 15.91% | 3 |
| Scotiabank | 1,601.24 | 26.55 | 7.88 | 15.85% | 4 |
| CIBC | 1,206.87 | 23.03 | 7.97 | 11.95% | 5 |
| National Bank | 673.87 | 11.13 | 3.80 | 6.67% | 6 |

### Lending and Deposit Comparison

| Bank | Total Loans | Total Deposits | Loan-to-Deposit Ratio |
|---|---:|---:|---:|
| RBC | 1,660.23 | 1,668.80 | 99.49% |
| TD | 1,289.21 | 1,565.50 | 82.35% |
| BMO | 830.01 | 1,033.66 | 80.30% |
| Scotiabank | 1,053.94 | 1,044.88 | 100.87% |
| CIBC | 736.98 | 844.16 | 87.30% |
| National Bank | 370.70 | 476.44 | 77.81% |

### Capital Adequacy and Credit Exposure

| Bank | CET1 Ratio | Total Expected Credit Losses |
|---|---:|---:|
| RBC | 13.49% | 7.41 |
| TD | 14.26% | 8.51 |
| BMO | 13.03% | 5.28 |
| Scotiabank | 13.09% | 7.35 |
| CIBC | 13.40% | 4.68 |
| National Bank | 13.51% | 2.38 |

These results are derived from the project's selected regulatory line items and analytical calculations.

Fiscal-period values should not automatically be interpreted as standalone quarterly or full-year financial results.

---

## 17. Key Business Findings

### Finding 1 — RBC Leads in Financial Scale

Royal Bank of Canada recorded the largest asset base among the six analyzed institutions, with approximately CAD 2.84 trillion in assets.

RBC also reported the highest selected revenue and net income figures in the financial scorecard.

- Total assets: CAD 2,836.71 billion.
- Revenue: CAD 50.95 billion.
- Net income: CAD 17.32 billion.
- Big Six asset share: 28.08%.

#### Business Interpretation

RBC demonstrates the largest financial scale within the selected peer group.

---

### Finding 2 — Significant Asset Concentration

RBC and TD together account for approximately 49.62% of combined Big Six assets.

Their combined asset base is approximately CAD 5.01 trillion.

#### Business Interpretation

Nearly half of the combined assets of the analyzed institutions are concentrated within the two largest banks.

This highlights significant differences in financial scale across the peer group.

---

### Finding 3 — TD Reports the Highest CET1 Ratio

TD recorded a CET1 ratio of 14.26%, the highest among the six analyzed institutions in the selected reporting period.

#### Business Interpretation

TD reported a comparatively higher common equity capital ratio within the peer group.

However, a comprehensive assessment of capital strength requires consideration of regulatory requirements, risk-weighted assets, liquidity, and institution-specific risk profiles.

---

### Finding 4 — Differences in Lending and Deposit Funding

Scotiabank recorded the highest calculated loan-to-deposit ratio at 100.87%, followed by RBC at 99.49%.

National Bank recorded the lowest calculated ratio at 77.81%.

#### Business Interpretation

These differences indicate variation in lending relative to deposit funding across the analyzed institutions.

A higher loan-to-deposit ratio does not independently establish excessive liquidity risk because financial institutions may use additional funding sources.

---

### Finding 5 — Absolute Credit Exposure Varies

TD recorded the highest absolute expected credit losses at CAD 8.51 billion.

National Bank recorded the lowest absolute expected credit losses at CAD 2.38 billion.

#### Business Interpretation

Absolute expected credit losses differ substantially across institutions.

However, financial scale, loan portfolio composition, credit quality, and macroeconomic assumptions must also be considered.

Higher absolute expected credit losses do not necessarily indicate weaker credit quality.

---

### Finding 6 — Larger Assets Do Not Always Mean Higher Profitability

BMO reported a larger asset base than both Scotiabank and CIBC.

However, its selected net income figure was lower than both institutions.

#### Business Interpretation

Financial scale alone is insufficient for evaluating profitability.

A comprehensive competitive assessment should also consider revenue generation, operational expenses, profit margins, and returns relative to assets and equity.

---

### Finding 7 — RBC Demonstrates Strong Historical Asset Growth

The executive overview reported year-over-year asset growth of approximately 13.02% for RBC in the selected September 2026 reporting period.

#### Business Interpretation

Historical growth analysis provides additional context beyond a single financial snapshot and allows users to evaluate how an institution's financial position changes over time.

Further analysis would be required to identify the underlying drivers of the reported asset growth.

---

### Finding 8 — Data Quality Directly Influences Financial Analysis

Recovering 155,224 additional Big Six analytical balance sheet records extended historical coverage from approximately 14 years to more than 30 years.

#### Business Interpretation

Incomplete source datasets can significantly restrict historical analysis and potentially affect business conclusions.

This finding highlights the importance of validating source completeness before developing financial reporting solutions.

---

## 18. Business Recommendations

Based on the analytical findings, several areas warrant further financial investigation.

### Monitor Financial Concentration

Track changes in the asset shares of major institutions to understand how competitive positioning evolves over time.

### Evaluate Profitability Relative to Financial Scale

Expand profitability benchmarking using return on assets, return on equity, efficiency ratios, and profit margins rather than relying solely on absolute revenue or net income.

### Investigate Lending and Funding Differences

Analyze loan-to-deposit ratios alongside liquidity indicators, wholesale funding, deposit composition, and regulatory liquidity requirements.

### Normalize Credit Risk Comparisons

Evaluate expected credit losses relative to loan portfolio size and portfolio composition to enable more meaningful comparisons between institutions of different financial scales.

### Monitor Historical Financial Trends

Use consistent reporting periods to identify financial growth, changes in profitability, and shifts in regulatory capital indicators.

### Strengthen Data Quality Controls

Implement automated source record count reconciliation and completeness checks before refreshing financial reporting systems.

These recommendations represent potential analytical investigation areas rather than investment or operational directives for any financial institution.

---

## 19. Business Value

The developed solution demonstrates how complex regulatory financial information can be converted into structured business intelligence.

### Potential Use Cases

| Business Function | Potential Application |
|---|---|
| Executive Management | High-level financial performance monitoring |
| Financial Analysis | Revenue, profitability, and growth analysis |
| Risk Management | Capital adequacy and credit exposure comparisons |
| Competitive Intelligence | Peer-group financial benchmarking |
| Business Intelligence | Interactive reporting and KPI monitoring |
| Financial Research | Historical financial trend investigation |
| Data Analytics | Reusable financial data transformations |

### Potential Benefits

- Reduced dependence on repetitive manual financial analysis.
- Improved visibility into historical financial trends.
- Consistent financial KPI definitions.
- Accessible cross-bank comparisons.
- Reusable analytical database views.
- Greater awareness of source data quality.
- Interactive financial exploration.

The project demonstrates potential business value rather than measured operational improvements from a deployed production system.

---

## 20. Repository Structure

```text
Canadian_Banking_Intelligence/
│
├── Power_BI/
│   └── Canadian_Banking_Intelligence.pbix
│
├── SQL/
│   ├── 01_setup.sql
│   ├── 02_analytics_views.sql
│   ├── 03_business_analysis.sql
│   └── 04_data_quality.sql
│
├── Screenshots/
│   ├── 01_Executive_Overview.png
│   ├── 02_Financial_Performance.png
│   ├── 03_Loans_and_Deposits.png
│   ├── 04_Risk_Analytics.png
│   ├── 05_Competitor_Intelligence.png
│   └── Architecture_Diagram.png
│
└── README.md
```

### SQL Scripts

| Script | Description |
|---|---|
| [01_setup.sql](SQL/01_setup.sql) | Creates database schemas, raw tables, and the bank dimension |
| [02_analytics_views.sql](SQL/02_analytics_views.sql) | Implements financial transformations and analytical views |
| [03_business_analysis.sql](SQL/03_business_analysis.sql) | Performs financial calculations, growth analysis, and competitive benchmarking |
| [04_data_quality.sql](SQL/04_data_quality.sql) | Performs data quality, completeness, and duplicate validation |

### Power BI Report

[Download Power BI Report](Power_BI/Canadian_Banking_Intelligence.pbix)

The repository contains the analytical scripts, dashboard screenshots, project architecture, Power BI report, and project documentation within this README.

Large original regulatory CSV datasets are available separately through the official data source links.

---

## 21. How to Reproduce the Project

### Prerequisites

- PostgreSQL
- pgAdmin or another PostgreSQL client
- Microsoft Power BI Desktop
- Original OSFI regulatory banking datasets
- Python for optional source file inspection

### Step 1 — Clone the Repository

```bash
git clone https://github.com/GautamV1/Canadian_Banking_Intelligence.git
```

### Step 2 — Download the Source Data

Download the following four CSV files from the official data sources listed earlier:

- banks_monthly_m4.csv
- banks_quarterly_p3.csv
- banks_quarterly_ba.csv
- banks_quarterly_e3.csv

Store the original CSV files in a local directory named Raw_Data or another preferred location.

Avoid opening and resaving the large CSV files using Excel, as this may truncate records or modify source formats.

### Step 3 — Configure PostgreSQL

Create a PostgreSQL database named:

```sql
CREATE DATABASE canadian_banking_analytics;
```

Connect to the newly created database.

Execute:

```text
SQL/01_setup.sql
```

This creates the database schemas, raw financial tables, and standardized bank dimension.

### Step 4 — Import the Financial Datasets

Import each CSV into its corresponding PostgreSQL raw table.

| CSV File | PostgreSQL Table |
|---|---|
| banks_monthly_m4.csv | raw.banks_monthly_m4 |
| banks_quarterly_p3.csv | raw.banks_quarterly_p3 |
| banks_quarterly_ba.csv | raw.banks_quarterly_ba |
| banks_quarterly_e3.csv | raw.banks_quarterly_e3 |

Recommended import configuration:

- Format: CSV
- Encoding: UTF-8
- Header: Enabled
- Delimiter: Comma
- Quote character: Double quote

Import into empty raw tables to avoid duplicate records.

### Step 5 — Create Analytical Views

Execute:

```text
SQL/02_analytics_views.sql
```

This creates the analytical financial views and consolidated financial scorecard.

### Step 6 — Perform Financial Analysis

Execute:

```text
SQL/03_business_analysis.sql
```

This reproduces financial calculations, historical growth analysis, rankings, and competitive benchmarking.

### Step 7 — Validate Data Quality

Execute:

```text
SQL/04_data_quality.sql
```

Review the resulting record counts, financial completeness, duplicate checks, and analytical validation results.

The expected record counts may differ if newer source datasets are used.

### Step 8 — Open the Power BI Report

Download and open:

```text
Power_BI/Canadian_Banking_Intelligence.pbix
```

In Power BI Desktop:

1. Navigate to Home.
2. Select Transform Data.
3. Open Data Source Settings.
4. Update the CSV file paths to match the local dataset locations.
5. Refresh the data model.
6. Explore the five interactive dashboard pages.

The Power BI report uses CSV-based data sources and does not require a direct connection to PostgreSQL.

Newer source files may require adjustments to data transformations or reporting-period filters.

---

## 22. Project Limitations

Although the project provides a comprehensive financial analytics demonstration, several limitations should be considered:

- The analysis focuses exclusively on Canada's Big Six banks.
- Financial calculations are based on selected regulatory line items.
- The financial scorecard uses fixed reporting periods.
- Monthly balance sheet dates and fiscal-quarter periods are distinct reporting dimensions.
- Some source financial observations contain missing values.
- Absolute credit loss values are not adjusted for institution size or portfolio composition.
- Asset share represents the analyzed Big Six institutions, not the entire Canadian banking industry.
- PostgreSQL and Power BI operate as separate analytical workflows.
- Source data refresh is currently performed manually.
- Full record-by-record source reconciliation was not performed.
- Complete historical coverage was verified in PostgreSQL; equivalent coverage across every Power BI visual was not independently audited.
- The reorganized SQL scripts have not been independently execution-tested in a fresh PostgreSQL environment.
- No production deployment or measured operational performance improvement is claimed.

These limitations provide context for interpreting the financial results and identify opportunities for future development.

---

## 23. Future Enhancements

Potential future improvements include:

### Data Engineering

- Direct PostgreSQL integration with Power BI.
- Automated regulatory data ingestion through APIs.
- Incremental data loading.
- Automated pipeline orchestration.
- Cloud-based PostgreSQL deployment.
- Automated data quality monitoring.

### Financial Analytics

- Return on Assets (ROA).
- Return on Equity (ROE).
- Risk-adjusted credit loss analysis.
- Liquidity coverage analysis.
- Additional banking profitability indicators.
- Macroeconomic financial analysis.
- Dynamic reporting-period selection.

### Business Intelligence

- Automated dashboard refresh.
- Power BI Service deployment.
- Scheduled financial reporting.
- Mobile-optimized reporting.
- Enhanced drill-through analysis.

### Advanced Analytics

- Financial forecasting.
- Historical trend prediction.
- Anomaly detection.
- Credit risk modelling.
- Predictive financial performance analysis.

These enhancements could extend the project toward a more automated and scalable financial intelligence platform.

---

## 24. Skills Demonstrated

### Technical Skills

- Advanced SQL
- PostgreSQL
- Relational Database Management
- Data Modelling
- Data Cleaning
- Data Transformation
- Data Quality Validation
- Power BI
- DAX
- Power Query
- Python-Based Data Inspection
- Financial KPI Development
- Database Transactions
- Data Recovery
- Interactive Dashboard Development
- GitHub Version Control

### Analytical Skills

- Financial Statement Analysis
- Competitive Benchmarking
- Historical Trend Analysis
- Profitability Analysis
- Financial Risk Interpretation
- Root Cause Investigation
- Data Quality Problem-Solving
- Business Performance Analysis
- Financial KPI Reconciliation

### Business Skills

- Business Requirements Understanding
- Analytical Storytelling
- Executive Reporting
- Business Intelligence
- Financial Data Interpretation
- Technical Documentation
- Data-Driven Decision Support

---

## 25. Conclusion

Canadian Banking Intelligence demonstrates the transformation of large-scale regulatory financial datasets into structured analytical insights and interactive business intelligence reports.

The project combines PostgreSQL, advanced SQL, Power Query, DAX, Python, and Microsoft Power BI to investigate financial performance, profitability, historical growth, lending activities, capital adequacy, and credit exposure across Canada's Big Six banks.

One of the most significant technical achievements was identifying and resolving a historical data truncation issue that resulted from spreadsheet row limitations.

By restoring the original financial dataset, the project recovered 155,224 additional analytical balance sheet records and extended the database's historical coverage to more than 30 years.

The final analytical solution includes:

- Approximately 2.39 million raw financial records.
- 453,349 analytical records.
- 99.84% non-null financial value completeness.
- Four regulatory financial datasets.
- Six major Canadian financial institutions.
- Five interactive Power BI dashboard pages.
- Advanced SQL financial analysis.
- A consolidated financial scorecard.

Beyond dashboard development, this project demonstrates the importance of understanding business requirements, validating source data, designing reusable analytical structures, resolving real-world technical challenges, and communicating financial insights effectively.

The project reflects practical skills applicable to Data Analyst, Business Intelligence Analyst, Financial Data Analyst, Reporting Analyst, and SQL Analyst positions.

---

## Author

### Gautam Verma

**Master of Science in Computer Science**  
Lakehead University, Ontario, Canada

**Professional Focus**

Data Analytics | Business Intelligence | Financial Analytics | SQL | PostgreSQL | Power BI | Data Engineering

[GitHub Profile](https://github.com/GautamV1)

---

## Acknowledgements

- Office of the Superintendent of Financial Institutions (OSFI) — Regulatory financial data.
- Government of Canada Open Government Portal — Public financial datasets.
- PostgreSQL — Relational database and analytical environment.
- Microsoft Power BI — Business intelligence and interactive reporting.

---

## Disclaimer

This project was independently developed for educational, analytical, and professional portfolio purposes using publicly available regulatory financial information.

The project is not affiliated with, sponsored by, or endorsed by OSFI or any of the financial institutions included in the analysis.

Financial results are based on selected regulatory datasets, reporting periods, and project-specific calculation methodologies.

The information presented does not constitute professional financial or investment advice.

---

**Developed by Gautam Verma**

*Transforming complex financial data into meaningful business intelligence.*
