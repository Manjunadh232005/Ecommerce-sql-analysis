# Ecommerce-sql-analysis
# E-commerce Sales and Customer Analysis (MySQL)

## Objective
Analyze sales, product categories, repeat customers and delivery
performance for an online marketplace.

## Data
Olist Brazilian E-Commerce dataset (Kaggle): 99,441 orders, 6 tables.

## Skills Used
Joins, CTEs, window functions (LAG, RANK), CASE, date functions, indexing.

## Key Findings
- Revenue peaked in November 2017 at about R$ 987,765, up 52.4% from October.
- Top categories in São Paulo: bed_bath_table, health_beauty, watches_gifts.
- Only 3% of customers (2,801 of 93,358) ordered more than once.
- Late deliveries averaged 2.27 stars vs 4.29 for on-time deliveries.

## Recommendations
- Plan stock and delivery capacity ahead of November.
- Prioritize the top categories in São Paulo promotions.
- Test follow-up offers to encourage a second purchase.
- Track late deliveries and warn customers early about delays.

## How to Run
1. Download the dataset from Kaggle.
2. Create a MySQL database named ecommerceanalytics.
3. Run load_data.py from the folder with the CSV files.
4. Run the queries in analysis.sql.
