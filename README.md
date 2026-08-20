# Customer Segmentation & Outreach Analytics

## 1. Problem Statement
Targeted B2B outreach often struggles with low conversion rates due to fragmented customer demographics, unsegmented email domains, and a lack of regional engagement insights across wide audience bases.

## 2. Business Objective
To transform an unstandardised 51,000-record customer database into actionable outreach insights by mapping global geographic density, domain market share, corporate department breakdowns, and technical skill distributions.

## 3. Tools & Techniques Used
* **SQL (MySQL / DBeaver):** Data staging, duplicate removal using CTEs/Window functions, string parsing (`SUBSTRING_INDEX`), and missing value imputation.
* **Tableau Public:** Mixed-chart interactive dashboard architecture (Geographic Map, Email Domain Treemap, Department/Skill Bar Charts, Packed Bubbles) with dynamic cross-filtering.

## 4. Key Insights
* **Global Market Reach:** Customer footprint spans 235 countries, with strong operational density in regional hubs across North America, Europe, and Asia-Pacific.
* **Domain Market Share:** Over 500 email domains identified; top domain providers include `japanpost.jp`, `sina.com.cn`, `ow.ly`, and `businessinsider.com`.
* **Corporate Balance:** Customer representation is evenly spread across 12 distinct departments, led by Business Development, Services, and Human Resources.
* **Demographic Parity:** Gender distribution shows strong balance (44.94% Male vs 44.92% Female), with diverse representation across all segment groups.

## 5. Business Recommendations
* **Segmented Email Campaigns:** Tailor email deliverability protocols based on domain market shares (e.g., specific routing for `.jp` and `.cn` domain clusters).
* **Targeted Content Strategy:** Align outreach copy with dominant department groups (Business Development and HR) and highlight top-trending technical skills in campaign materials.
* **Regional Event Activation:** Prioritise field sales and marketing investments in top-density country hubs identified on the geographic map.

## 6. Dashboard & Artifacts
* **Interactive Tableau Dashboard:** [View Live Dashboard on Tableau Public](https://public.tableau.com/views/CustomerSegmentationOutreachAnalytics/CustomerSegmentationOutreachAnalytics?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
* **SQL Cleaning Script:** [`data_cleaning.sql`](./data_cleaning.sql)
* **Cleaned Dataset:** [`customer_segmentation_cleaned.csv`]

![Dashboard Overview]<img width="1162" height="498" alt="Customer segmentation_Dashboard" src="https://github.com/user-attachments/assets/49e077c8-75d1-4502-8729-46d5289ee2a4" />
