# SQL Campaign Analysis – Marketing Performance

**Author:** [Your Name]  
**Date:** [Current Date]  
**Tools:** MySQL, SQL (JOINs, Aggregations, Window Functions)

## Project Overview

Analyzed email marketing campaign performance using SQL. Evaluated conversion rates by campaign, region, customer plan type, and monthly trends.

## Database Schema

- **users** (20 rows): customer information
- **campaigns** (5 rows): marketing campaigns  
- **clicks** (25 rows): click and conversion tracking

## Key Findings

| Metric | Result |
|--------|--------|
| Best campaign | Retention Deal (75% conversion) |
| Best region | East (83.33% conversion) |
| Best plan type | Standard (55.56% conversion) |
| Data quality | 100% clean – no missing relationships |

## SQL Skills Demonstrated

- INNER JOIN / LEFT JOIN
- GROUP BY with aggregations (COUNT, SUM, ROUND)
- Window Functions (RANK)
- Date formatting (DATE_FORMAT)
- Data quality validation

## Queries Included

1. Basic JOIN – click data with user/campaign info
2. Conversion rate by campaign
3. Conversion rate by region
4. Conversion rate by plan type
5. Campaign performance ranking (window function)
6. Data quality check – users with no clicks
7. Monthly conversion trends

## How to Reproduce

mysql -u root -p campaign_analysis < queries.sql

## Contact

LinkedIn: linkedin.com/in/yourusername
GitHub: github.com/yourusername


---

### Step 2: Create report.md

Create `report.md` in your project folder:

```markdown
# SQL Campaign Analysis – Executive Summary

## Business Problem

Marketing team ran 5 email campaigns in Q2-Q3 2024. Need to identify:
- Which campaigns drive highest conversions
- Which regions/customer segments respond best
- Monthly performance trends

## Data Overview

| Table | Rows | Description |
|-------|------|-------------|
| users | 20 | Customer demographics |
| campaigns | 5 | Campaign details |
| clicks | 25 | Click and conversion tracking |

## Results

### Campaign Performance

| Campaign | Clicks | Conversions | Rate |
|----------|--------|-------------|------|
| Retention Deal | 4 | 3 | **75.00%** |
| Flash Sale | 6 | 3 | 50.00% |
| Referral Bonus | 5 | 2 | 40.00% |
| Summer Sale | 6 | 2 | 33.33% |
| Welcome Offer | 4 | 1 | 25.00% |

### Regional Performance

| Region | Clicks | Conversions | Rate |
|--------|--------|-------------|------|
| East | 6 | 5 | **83.33%** |
| West | 7 | 3 | 42.86% |
| South | 6 | 2 | 33.33% |
| North | 6 | 1 | 16.67% |

### Customer Plan Performance

| Plan | Clicks | Conversions | Rate |
|------|--------|-------------|------|
| Standard | 9 | 5 | **55.56%** |
| Premium | 5 | 2 | 40.00% |
| Basic | 11 | 4 | 36.36% |

### Monthly Trends

| Month | Clicks | Conversions | Rate |
|-------|--------|-------------|------|
| June | 12 | 5 | 41.67% |
| July | 9 | 3 | 33.33% |
| August | 4 | 3 | **75.00%** |

## Recommendations

1. **Scale Retention Deal** – Highest performing campaign (75% conversion)
2. **Target East region** – 83% conversion rate vs 42% average elsewhere
3. **Focus on Standard plan customers** – 55.56% conversion rate
4. **Investigate North region** – Only 16.67% conversion (below average)

## Next Steps

- Run A/B test on Retention Deal vs Flash Sale
- Personalize offers for North region
- Test higher offer values for Basic plan customers

## SQL Queries Used

- INNER JOIN / LEFT JOIN for table relationships
- GROUP BY with COUNT, SUM, ROUND aggregations
- Window Function (RANK) for campaign ranking
- DATE_FORMAT for monthly grouping
- NULL checking for data validation