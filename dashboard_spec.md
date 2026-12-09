&#x20;**Dashboard Specification — Blinkit Delivery SLA Analysis**



&#x20;1. Project Overview



Project: Blinkit Delivery SLA Analysis

Purpose: To analyse delivery compliance, identify the weakest delivery cells and categories, and present the findings through an interactive Tableau dashboard.



Compliance definition: A delivery is complete when `delivery\\\_minutes <= 10`. Deliveries completed in exactly 10 minutes are included.



Dashboard workbook: One Tableau workbook containing five worksheets and one dashboard.



\---



&#x20;2. Worksheet Specifications



&#x20;W1 — Daily Trend



Data source: `daily\\\\\\\_compliance.csv`



Purpose: Show how delivery compliance changes from day to day.



Chart type: Line chart



Tableau setup:

\- Columns: `order\\\_date`

\- Rows: `compliance\\\_pct`

\- Marks type: Line

\- Show `compliance\\\_pct` as a label.

\- Display `order\\\_date` as an exact date, not just year or month.



Annotations:



1\. Point annotation on the lowest daily compliance point:



&#x20;  "Lowest daily compliance: 72.86% (31 October 2026)."



2\. Area annotation covering the last seven days (26 October–1 November 2026):



&#x20;  "Last 7 Days: 26 October–1 November 2026. Average compliance was 76.14%, compared with 80.97% in the first 7 days."



Values to record:

\- First day compliance: 76.50%

\- Last day compliance: 73.91%

\- Lowest daily compliance: 72.86% on 31 October 2026

\- First 7 days average: 80.97%

\- Last 7 days average: 76.14%



\---



&#x20;W2 — Cluster-Band Cells



Data source: `cluster\\\_band\\\_cells.csv`



Purpose: Identify the weakest city and time-band combinations.



Chart type: Bar chart



Tableau setup:

\- Rows: `cell\\\_label`

\- Columns: `compliance\\\_pct`

\- Marks type: Bar

\- Sort bars in ascending order of `compliance\\\_pct`.

\- Show `compliance\\\_pct` as a label.

\- Highlight the three lowest cells using one highlight colour.

\- Display all remaining cells in dark grey.



Three lowest cells:

1\. Whitefield - Lunch: 42.63%

2\. Andheri - Evening: 48.49%

3\. Koramangala - Evening: 59.54%



\---



W3 — Worst N



Data source: `cluster\\\_band\\\_cells.csv`



Purpose: Display the lowest N city and time-band combinations.



Chart type: Horizontal bar chart



Tableau setup:

\- Rows: `cell\\\_label`

\- Columns: `compliance\\\_pct`

\- Marks type: Bar

\- Sort bars in ascending order.

\- Show `compliance\\\_pct` as a label.

\- Create a parameter named `Worst N`.

\- Parameter data type: Integer

\- Current value: 3

\- Allowed values: Range

\- Minimum: 3

\- Maximum: 7

\- Step size: 1

\- Use a Bottom N filter on `cell\\\_label`, controlled by the `Worst N` parameter, based on average `compliance\\\_pct`.



Expected result at N = 3:

1\. Whitefield - Lunch: 42.63%

2\. Andheri - Evening: 48.49%

3\. Koramangala - Evening: 59.54%



Additional validation: By changing the parameter to N = 5 , two more cities with band occurs are Powai-Evening(74.26%) , Powai-Lunch(77.87%)



\---



W4 — Category Compliance



Data source: `category\\\_compliance.csv`



Purpose: Compare delivery compliance across product categories.



Chart type:\*\*  Bar chart



Tableau setup:

\- Rows: 'Compliance Pct'

\- Columns: `Category`

\- Marks type: Bar

\- Sort bars in ascending order.

\- Show `compliance\\\_pct` as a label.

\- Highlight Fruits \& Vegetables using a separate highlight colour.

\- Display the other four categories in dark grey.



Expected values:

\- Fruits \& Vegetables: 62.40%

\- Household: 81.63%

\- Snacks & Beverages: 83.56%

\- Personal Care: 84.57%

\- Dairy & Bread: 84.74%



\---



&#x20;W5 — Big Numbers



Data source: `kpi\\\_summary.csv`



Purpose: Display the key compliance figures clearly.



Views: Three separate big-number views using Text marks.



Tableau setup:

\- View 1: Overall compliance — 79.01%

\- View 2: First 7 days compliance — 80.97%

\- View 3: Last 7 days compliance — 76.14%

\- Used large, readable text.

\- Include a clear title for each number.



\---



3\. Dashboard



Dashboard name: Blinkit Delivery SLA Dashboard



Dashboard size: Fixed size, 1200 × 768 pixels.



Dashboard components and order:\*\*

1\. Dashboard title - Blinkit Delivery SLA Analysis Dashboard

2\. W5 — Big Numbers

3\. W3 — Worst N

4\. W1 — Daily Trend

5\. W2 — Cluster-Band Cells

6\. W4 — Category Compliance



City filter:

\- Display the `city` filter on the dashboard.

\- Apply the city filter to W2 only.

\- Do not apply the city filter to W1, W3, W4 or W5.

\- W3 must remain independent of the city filter so it can show the lowest N cells across the complete dataset.



Dashboard interaction:

\- Configure W2 to act as a filter for W3 when a bar is clicked.

\- Clicking Whitefield - Lunch in W2 should filter W3 to show only Whitefield - Lunch with 42.63%.

\- The city filter should not affect W3 because W3 must retain its overall lowest-N comparison.



\---







**Task 4. Five-Point Story**



1 — Overall Delivery Performance



Caption: Overall delivery compliance was 79.01%, while the first 7 days achieved 80.97% and the last 7 days achieved 76.14%.



View shown: W5 — Big Numbers.



Annotation text: Overall Compliance: 79.01%; First 7 Days: 80.97%; Last 7 Days: 76.14%.



2 — Daily Compliance Trend



Caption: Daily delivery compliance reached its lowest point at 72.86% on 31 October 2026.



View shown: W1 — Daily Trend.



Annotation text: Lowest daily compliance: 72.86% (31 October 2026).



3 — Recent Performance Decline



Caption: Average compliance decreased from 80.97% in the first 7 days to 76.14% in the last 7 days.



View shown: W1 — Daily Trend.



\*\*Annotation text:\*\* Last 7 Days: 26 October–1 November 2026. Average compliance was 76.14%, compared with 80.97% in the first 7 days.



4 — Critical Delivery Bottlenecks



Caption: Whitefield - Lunch recorded the lowest cell compliance at 42.63%, followed by Andheri - Evening at 48.49% and Koramangala - Evening at 59.54%.



View shown: W2 — Cluster-Band Cells and W3 — Worst N.



Annotation text: The three lowest-performing cells are Whitefield - Lunch (42.63%), Andheri - Evening (48.49%) and Koramangala - Evening (59.54%).



5 — Category Performance Gap



Caption: Fruits \& Vegetables had the lowest category compliance at 62.40%, compared with 81.63% for Household.



View shown: W4 — Category Compliance.



Annotation text: Fruits \& Vegetables recorded 62.40% compliance, the lowest among the five categories.


TableAu Public Link - https://public.tableau.com/authoring/Blinkit_SLA_analysis/Dashboard1#2
