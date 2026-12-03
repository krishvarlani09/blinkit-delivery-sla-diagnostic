# blinkit-delivery-sla-diagnostic
Blinkit Delivery SLA Diagnostic Project - SQL,  Excel and TableAu
Blinkit Delivery SLA Diagnostic
Project Overview

This project investigates delivery performance against Blinkit's 10-minute delivery promise across Mumbai and Bengaluru. The goal is to move beyond a single city-wide average and identify the dark-store clusters, operating-hour bands, and product categories where delivery compliance is weakest.
The project uses a deterministic, simulated dataset created for this exercise. It does not describe real Blinkit operations.

Business Problem
The regional operations director needs to know where and when delivery performance is falling short so that operational decisions can be targeted. These decisions may include adding riders or staff to specific dark-store clusters during specific hours, or holding back new-customer promotions in those areas.
The review is weekly. The central success target is:
> At least 80% of delivered orders should arrive within 10 minutes in every cluster and every hour band.

KPI Definition
KPI: Sub-10-Minute Compliance
An order is on time when its delivery time is 10 minutes or less. Exactly 10 minutes counts as on time. Cancelled orders are excluded because they have no delivery time.
Sub-10-Minute Compliance (%) =
    Number of delivered orders with delivery_minutes <= 10
    ------------------------------------------------------ × 100
                 Number of delivered orders
```
Date field: `order_date`
Source table: `orders` in `blinkit_sla.db`
Target: 80%
Project period: 5 October 2026 to 1 November 2026
KPI owner: Regional Operations Director
The distinction between `<= 10` and `< 10` is important: orders delivered in exactly 10 minutes must be counted as on time under the agreed KPI definition.

Project Workflow
The work is organized into four connected parts. Each part provides inputs for the next.

Part A — Requirements and KPI Definition
Document the business requirements before analysing the data.
Key outputs:
`requirements.md`
Stakeholder grid and ownership of official numbers
Rewritten discovery questions and playback
Ask → Need → Build mapping
KPI definition, decision log, and out-of-scope items


Part B — SQL: Segmentation and Exports
Generate the deterministic SQLite database, verify its contents, analyse delivery compliance, and export the results used in later parts.
Key outputs:
`generate_data.py`
`blinkit_sla.db`
`verify.sql`
`01_foundations.sql`
`02_aggregation_joins.sql`
`03_segments.sql`
`04_trend.sql`
`cluster_band_cells.csv`
`daily_compliance.csv`
`category_compliance.csv`
`kpi_summary.csv`
`focus_delivery_minutes.csv`


Part C — Spreadsheet Statistics
Import the exact CSV exports from Part B without editing the source data. Calculate descriptive statistics and empirical probabilities for the three focus cells, build a compliance heat table, and reconcile the spreadsheet calculations with the SQL results.
Key output:
A committed Excel workbook (`.xlsx`) containing the `Focus Minutes`, `Cells`, and `Cell Stats` sheets, plus the heat-table/pivot analysis required by the brief.

Part D — Dashboard Specification, Report, and AI Log
Use the Part B exports to build and check the requested views, then document the dashboard and story in Markdown. Prepare a concise decision report and record how AI was used and how the output was validated.
Key outputs:
`dashboard_spec.md`
`one_page_report.md`
`ai_log.md`
The dashboard is submitted as a written specification with the view settings and displayed values; a published dashboard link is not part of the submission.

Tools
The project can be completed using free tools:
Python 3.9+ and the built-in `sqlite3` module for database generation and validation
SQLite or a free online SQLite environment for SQL queries
Google Sheets or Excel for spreadsheet analysis
Tableau Public for building and checking the dashboard views
GitHub for version control and final submission
A free AI chat assistant for the AI-assisted drafting task

Repository Structure
The repository should contain the required project artifacts on the `main` branch. A suggested organization is:

blinkit-delivery-sla-diagnostic/

│── requirements.md
│── dashboard_spec.md
│── one_page_report.md
├─ generate_data.py
├── blinkit_sla.db
├── verify.sql
├── 01_foundations.sql
├── 02_aggregation_joins.sql
├── 03_segments.sql
├── 04_trend.sql
├── cluster_band_cells.csv
├── daily_compliance.csv
├── category_compliance.csv
├── kpi_summary.csv
├── focus_delivery_minutes.csv
├── spreadsheet_workbook.xlsx
└── ai_log.md

```
Conclusion

This project combines SQL, Python, and spreadsheet analysis to create a data-driven approach to 10 minutes promise planning. It identifies where the promise is slipping in which city, cluster and in which hour-band.
