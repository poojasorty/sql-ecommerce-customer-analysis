# E-Commerce Customer Behavior Analysis | SQL

**Author:** Pooja Sorty
**Tool:** MySQL 8.0
**Dataset:** 150 customers, 11 columns

## Business Questions Answered
- Which membership tier drives the most revenue?
- Which cities have highest and lowest satisfaction?
- Which customers are at churn risk right now?
- How do we classify all customers by churn risk?
- Who are the top 3 spenders in each city?
- Which customers spend above their city average?
- Which age group spends the most?

## Key Findings
- Gold members generate 3x more revenue than bronze despite similar count
- SF and NY have highest spend and 100% satisfaction rate
- 7 customers are high churn risk mostly silver and bronze members
- Gold members dominate top 3 spenders in SF and NY
- 26-30 age group has highest avg spend of 1168.6

## SQL Concepts Used
- GROUP BY, SUM, AVG, COUNT
- CASE WHEN for classification and conditional counting
- Window functions — RANK() and AVG() OVER PARTITION BY
- CTEs for multi-step analysis
- WHERE and AND filtering

## Files
- ecommerce_analysis.sql — all 7 queries with insights
- customers.csv — raw dataset
- screenshots — query result previews
