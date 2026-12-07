# UPI-Transactions-Analysis-
# UPI Transactions Analysis Dashboard

An end-to-end data analytics portfolio project using **Power Query, SQL, and Microsoft Excel** to explore transaction volume, payment outcomes, app and bank activity, customer segments, and transaction patterns.

## Project Overview

Power Query is used to clean and prepare the transaction data, SQL to analyze and validate key measures, and Excel PivotTables, PivotCharts, and slicers to present the results in an interactive dashboard.

## Tools and Skills

- **Power Query:** Data cleaning and preparation
- **SQL (MySQL):** Aggregation, conditional analysis, trend analysis, data quality checks, and validation
- **Microsoft Excel:** PivotTables, PivotCharts, slicers, KPI cards, and dashboard design

## Dataset

The analyzed workbook contains **502,887 transaction records** and **23 fields**, including transaction date and time, UPI app, customer age group and gender, state and city, merchant, transaction type, payment mode, bank, transaction amount, cashback, status, failure reason, risk score, and suspected-fraud flag. The recorded dates cover **May 1–31, 2026**.

- **Dataset source:** [Add dataset name, publisher, and URL]
- **License/terms:** [Add the dataset license or terms of use]
- **Data type:** [Confirm whether the records are synthetic, anonymized, or operational]

Document the source and license before publishing. Do not include customer-level or otherwise sensitive data unless it is explicitly safe and permitted to share.

## Workflow

1. Clean and prepare the source data in Power Query.
2. Load the prepared data into MySQL and run the SQL analyses.
3. Build Excel PivotTables and PivotCharts from the prepared data.
4. Add slicers and KPI cards to explore the dashboard by available dimensions.
5. Reconcile key Excel totals with SQL results and document the metric definitions.

## Key Findings

These are the saved, unfiltered baseline results in the workbook:

- **502,887** total transaction records
- **₹44.25 crore** total recorded transaction amount
- **₹34.63 lakh** total recorded cashback
- **91.0%** success rate, representing 457,633 successful transactions
- **35,213** failed transactions (**7.0%**), **9,996** pending (**2.0%**), and **45** refunded (under **0.1%**)
- **PhonePe** has the largest transaction count: 242,712 (**48.3%**)
- **P2M** has the largest recorded amount by transaction type: **₹18.88 crore**
- The **25–34** age group has the largest recorded amount among the listed age groups: **₹16.85 crore**
- **17,089** records carry a suspected-fraud flag; this is a data flag, not confirmation of fraud

Amounts are sums of the dataset's `Amount_INR` field across the included records. They should not be interpreted as settled funds, platform revenue, or profit without additional definitions. These findings describe this dataset and period only.

## Repository Structure

```text
upi-transactions-analysis/
├── README.md
├── excel/
│   └── UPI_Transactions_Dashboard.xlsx
├── sql/
│   └── upi_analysis.sql
├── images/
│   └── dashboard_preview.png
├── data/
│   └── README.md        # Source, license, data dictionary, and access instructions
└── .gitignore
```

Include the Excel workbook, your SQL queries, and a clear dashboard screenshot. For a large or restricted raw dataset, document where it came from and how to obtain it instead of committing the raw file.

## Reproducing the Analysis

1. Obtain the dataset from its source and follow its license or terms.
2. Use Power Query to clean the data and export or load the prepared table.
3. Import the prepared data into MySQL. The SQL file expects a table named `upi_transactions`; update the table or field names if your import uses different names.
4. Run the SQL queries and compare key totals with the unfiltered Excel dashboard.
5. Open the Excel workbook, refresh the PivotTables, and test every slicer against each relevant visual.

## Limitations

- The dataset covers one month, so it cannot establish long-term trends or seasonality.
- Dataset source, license, and representativeness should be documented before publication.
- A suspected-fraud flag is not a confirmed fraud outcome.
- Total transaction amount may include records with different statuses; it is not necessarily settled value or revenue.
- Report slicer-filtered results only after confirming that all relevant dashboard visuals update correctly.

## Portfolio Summary

This project demonstrates data preparation, SQL analysis, Excel reporting, metric validation, and communication of business findings. Add a screenshot of the finished dashboard and link to the SQL file so reviewers can inspect the results and analysis.
