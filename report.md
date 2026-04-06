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