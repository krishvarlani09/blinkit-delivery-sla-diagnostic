**Task 5- AI-Assisted Drafting and Validation Log**



&#x20;1. AI Usage



AI assistant used: ChatGPT



Purpose: Drafting and improving the one-page Blinkit Delivery SLA report using already-verified analysis results.



AI was used for writing and editing only. It was not asked to calculate or recompute the analysis results.



&#x20;2. Exact Prompt



**Task**

Write a one-page report for Blinkit's Delivery SLA Analysis project.



**Context**

Use the verified compliance figures from the analysis:

\- Overall compliance: 79.01%.

\- First 7 days: 80.97%.

\- Last 7 days: 76.14%.

\- Whitefield - Lunch: 42.63%.

\- Andheri - Evening: 48.49%.

\- Koramangala - Evening: 59.54%.

\- Fruits \& Vegetables: 62.40%.

\- Household: 81.63%.

\- Lowest daily compliance: 72.86% on 31 October 2026.



Period: 5 October–1 November 2026. Compliance includes deliveries completed in 10 minutes or less.



**Constraints**

Use only verified numbers. Do not invent causes or recalculate figures. State what each comparison is against. Mention daily noise and approximately 200 delivered orders per day. Use plain, calm language.



**Format**

Maximum 350 words, with all nine required report sections: Headline, Audience and Timeline, Data Source and Period, Decision Required, What We Found, Evidence, Recommendation, Next Steps and Limitations.



3\. First Draft Problems and Prompt Changes



Problem 1: Overstated trend

\- First draft wording: "declining from 80.97% to 76.14%."

\- Issue: Two seven-day averages alone do not establish a continuous downward trend.

\- Prompt change: Require explicit comparison of the first and last seven-day averages without claiming a continuous trend.



Problem 2: Vague recommendation

\- First draft wording: "Prioritize investigation of Whitefield - Lunch."

\- Issue: It does not specify a concrete action or responsible role.

\- Prompt change: Require specific actions tied to a named cell or category, with an owner and due date.



4\. Validation Note



Title: Blinkit Delivery SLA Analysis — One-Page Report Validation



Sources:

\- `daily\_compliance.csv`

\- `cluster\_band\_cells.csv`

\- `category\_compliance.csv`

\- `kpi\_summary.csv`

\- `focus\_delivery\_minutes.csv`



AI Usage: AI assisted with drafting and improving the report wording. All analysis figures were supplied as already-verified numbers.



Manual Checks Performed:

\- Compared the overall, first-seven-day and last-seven-day compliance figures with the recorded analysis results.

\- Checked the three bottleneck cell values against the Part B results.

\- Checked the five category compliance values against the recorded results.

\- Reviewed the Tableau dashboard against the expected values and worksheet requirements.



Changes Made:

\- Reworded the period comparison to avoid implying an unsupported continuous trend.

\- Made recommendations more specific.

\- Retained the phrase "cause unknown" where the data does not establish a cause.

\- Included daily noise as a limitation.



Analysis Limits:

The available data identifies compliance differences but does not establish their causes. Daily results may fluctuate because of the approximately 200 delivered orders per day. Other possible explanations, such as staffing, demand and product mix, were not tested.

