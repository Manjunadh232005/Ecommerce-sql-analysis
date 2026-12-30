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
- Revenue means item prices on delivered orders, excluding shipping.

## Recommendations
- Check whether the November peak repeats before planning stock around it.
- Prioritize the top categories in São Paulo promotions.
- Test follow-up offers to encourage a second purchase.
- Track late deliveries and warn customers early about delays.

## How to Run
1. Download the dataset from Kaggle.
2. Create a MySQL database named ecommerceanalytics.
3. Run load_data.py from the folder with the CSV files.
4. Run the queries in analysis.sql.
## Results
### Monthly revenue
<img width="1128" height="590" alt="01_Monthly_Revenue" src="https://github.com/user-attachments/assets/efc5564a-65a5-4b65-9159-c1cb1a95242d" />

### Revenue Growth
<img width="1077" height="587" alt="02_Revenue_Growth" src="https://github.com/user-attachments/assets/9f5b655e-8a1d-4e41-b76f-597d64212757" />

### SP Top Categories
<img width="1031" height="508" alt="03_SP_Top_Categories" src="https://github.com/user-attachments/assets/48afa2d8-218d-4938-a239-61cd31fcf2e9" />

### Repeat Customers
<img width="968" height="542" alt="04_Repeat_Customers" src="https://github.com/user-attachments/assets/95c1551f-0880-44e2-952d-a269d1450464" />

### Late Delivery
<img width="1083" height="572" alt="05_Late_Delivery" src="https://github.com/user-attachments/assets/37a610d3-887a-45cd-9f93-5b1ec545b8c4" />
