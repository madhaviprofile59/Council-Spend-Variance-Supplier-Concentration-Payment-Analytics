
# Local Council Spending Analysis

## Project Overview

An end-to-end data analytics project using Python, MySQL and Power BI to analyse 50,000 sample council transactions.

The project focuses on budget variance, spending trends, supplier concentration, procurement analysis and payment monitoring, supported by a structured ETL pipeline, data quality controls and execution auditing.

## Tools and Technologies

- **Python:** pandas, NumPy and Matplotlib
- **MySQL:** Data loading, validation, CTEs, window functions and reporting views
- **Power BI:** Data modelling, DAX and interactive dashboards
- **Git and GitHub:** Version control and documentation


## Project Workflow

**Raw Data (50,000 transactions)**

↓
 
**Python — Data Ingestion, Cleaning and Validation**

↓

**Accepted (49,570) | Rejected (180) | Review (250)**

↓

**MySQL — Staging, Validation and Execution Audit**

↓

**SQL — Reporting Views and Business Analysis**

↓

**Power BI — Interactive Dashboards and Insights**

### Phase 1 — Python Data Cleaning and Validation

- Performed data ingestion, profiling and exploratory analysis.
- Implemented validation rules for invalid dates, missing mandatory fields, duplicate transaction IDs, invalid currencies and numerical amounts.
- Routed negative spending amounts for review.
- Standardised payment statuses and flagged missing suppliers.
- Flagged recorded transactions above £50,000 without removing them.
- Generated exception files with reason codes and source row numbers.
- Produced a data quality summary containing 53 unique metrics.

### Phase 2 — MySQL Loading and Analysis

- Implemented staging tables and transaction-controlled data loading.
- Created a load audit table with dynamic run IDs, timestamps, reconciliation counts and execution status.
- Validated row counts and financial totals before promoting data into the final reporting table.

Developed four reporting views:

| Reporting View | Purpose |
| --- | --- |
| Budget Variance Register | Identify and rank overspending and underspending |
| Monthly Spend Against Budget | Monitor spending trends |
| Procurement Concentration | Analyse suppliers, procurement methods and funding sources |
| Governance and Payment Summary | Monitor payment statuses and council-level exceptions |

### Phase 3 — Power BI Reporting

Developed four interactive reporting pages using data modelling, DAX measures, KPI cards, trend analysis and conditional formatting.

- Executive Summary
- Council and Department Analysis
- Supplier and Procurement
- Payment Status and Data Quality

## Dashboard Preview

![Supplier and Procurement dashboard](./PowerBI/supplier-and-procurement-dashboard.png)

## Key Findings

| Metric | Result |
| --- | ---: |
| Input transactions | 50,000 |
| Accepted transactions | 49,570 |
| Rejected transactions | 180 |
| Transactions requiring review | 250 |
| Total accepted actual spend | £617.07m |
| Total accepted budget | £648.48m |
| Recorded spend | £494.67m |
| High-value recorded transactions | 1,362 |
| Unaccounted records | 0 |

- Frameworks accounted for the highest recorded spend among procurement methods at £106.68m.
- Public Health Grant was the largest funding source shown at £127.84m.
- Northstar Care Group accounted for 10.48% of Eastford Council's recorded spend.

## Data Quality and Reproducibility

The ETL pipeline was tested through repeated executions to verify consistent results.

- Python dependencies documented in `requirements.txt`.
- Unique execution run IDs and timestamps generated.
- SHA-256 checksum comparison passed for all four Python output files.
- Quality summary validated with zero duplicate metrics.
- SQL Runs 5 and 6 completed successfully with matching row counts and financial totals.
- Re-runnable SQL scripts and separate historical migration scripts implemented.

## Project Files

| Resource | Description |
| --- | --- |
| [Raw Data](raw/) | Original dataset |
| [Processed Data](processed/) | Accepted data, review records and quality summary |
| [Rejected Records](rejected/) | Rejected transactions |
| [Python Notebook](python/local%20council.ipynb) | Data cleaning and validation |
| [SQL Scripts](sql/) | Database creation, loading and reporting |
| [Power BI](PowerBI/) | Interactive reporting |
| [Requirements](requirements.txt) | Python dependencies |

## How to Run

1. Install dependencies using `pip install -r requirements.txt`.
2. Execute the Python notebook with the raw dataset at the specified relative path.
3. Copy the generated CSV files into the permitted MySQL import directory and configure the import paths.
4. Execute the table creation, staged loading and reporting view scripts in sequence, following the validation and commit instructions.
5. Connect and refresh the Power BI report.

## Business Value

The project demonstrates how a validated and reproducible analytics pipeline can support financial monitoring, identify budget deviations, improve procurement visibility and strengthen data governance.

---

*This project uses a sample council spending dataset for portfolio and educational purposes.*
