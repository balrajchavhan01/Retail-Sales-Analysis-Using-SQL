# Retail-Sales-Analysis-Using-SQL


## Project Overview

**Project Title:** Retail Sales Analysis
**Level:** Beginner
**Database:** `Retails_sales`

This project demonstrates SQL skills used in data analysis, including data cleaning, exploratory data analysis (EDA), and business analysis. The dataset was imported directly into MySQL Workbench using the Import Wizard and then analyzed using SQL queries.

## Objectives

* Perform data cleaning and validation.
* Explore the retail sales dataset.
* Analyze customer purchasing behavior.
* Identify sales trends and top-performing customers.
* Generate business insights using SQL.

---

## Tools Used

* MySQL Workbench
* SQL
* CSV Dataset

---

## Data Import

The retail sales dataset was imported directly into MySQL Workbench from a CSV file using the Import Wizard.

No SQL script was used to create or populate the table.

Database used:

```sql
CREATE DATABASE IF NOT EXISTS Retails_sales;
USE Retails_sales;
```

---

## Data Cleaning

### Rename Incorrect Column Name

```sql
ALTER TABLE retails_sales
CHANGE COLUMN ï»¿transactions_id Transactions_id INT;
```

### Null Value Checks

```sql
SELECT * FROM retails_sales WHERE Transactions_id IS NULL;
SELECT * FROM retails_sales WHERE sale_date IS NULL;
SELECT * FROM retails_sales WHERE sale_time IS NULL;
SELECT * FROM retails_sales WHERE customer_id IS NULL;
SELECT * FROM retails_sales WHERE gender IS NULL;
SELECT * FROM retails_sales WHERE age IS NULL;
SELECT * FROM retails_sales WHERE category IS NULL;
SELECT * FROM retails_sales WHERE quantiy IS NULL;
SELECT * FROM retails_sales WHERE price IS NULL;
```

---

## Exploratory Data Analysis (EDA)

### Total Number of Sales Records

```sql
SELECT COUNT(Transactions_id) AS total_sales
FROM retails_sales;
```

### Total Revenue Generated

```sql
SELECT
    COUNT(Transactions_id) AS total_sales,
    SUM(total_sale) AS total_income
FROM retails_sales;
```

---

## Business Analysis Questions

### Q1. Retrieve all sales made on 2022-11-05

```sql
SELECT *
FROM retails_sales
WHERE sale_date = '2022-11-05';
```

### Q2. Clothing transactions with quantity greater than 4 during November 2022

```sql
SELECT *
FROM retails_sales
WHERE category = 'Clothing'
  AND quantiy > 4
  AND YEAR(sale_date) = 2022
  AND MONTH(sale_date) = 11;
```

### Q3. Calculate total sales for each category

```sql
SELECT
    category,
    SUM(total_sale) AS total_sales
FROM retails_sales
GROUP BY category;
```

### Q4. Average age of customers who purchased Beauty products

```sql
SELECT
    AVG(age) AS avg_age
FROM retails_sales
WHERE category = 'Beauty';
```

### Q5. Transactions where total sales exceed 1000

```sql
SELECT *
FROM retails_sales
WHERE total_sale > 1000;
```

### Q6. Total transactions by gender and category

```sql
SELECT
    gender,
    category,
    COUNT(Transactions_id) AS transactions
FROM retails_sales
GROUP BY gender, category;
```

### Q7. Average sale for each month

```sql
SELECT
    YEAR(sale_date) AS year,
    MONTH(sale_date) AS month,
    AVG(total_sale) AS avg_sale
FROM retails_sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY avg_sale DESC;
```

### Q8. Number of years available in the dataset

```sql
SELECT YEAR(sale_date)
FROM retails_sales
GROUP BY YEAR(sale_date);
```

### Q9. Top 5 customers based on highest sales

```sql
SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM retails_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;
```

### Q10. Number of unique customers in each category

```sql
SELECT
    category,
    COUNT(DISTINCT customer_id) AS customers
FROM retails_sales
GROUP BY category;
```

### Q11. Number of orders in each shift

```sql
SELECT
    CASE
        WHEN HOUR(sale_time) < 12 THEN 'Morning'
        WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(Transactions_id) AS number_of_orders
FROM retails_sales
GROUP BY shift
ORDER BY number_of_orders DESC;
```

---

## Key Findings

* Identified top 5 customers based on spending.
* Analyzed category-wise customer distribution.
* Examined high-value transactions above 1000.
* Evaluated monthly sales performance.
* Categorized orders into Morning, Afternoon, and Evening shifts.
* Generated revenue and transaction summaries.

---

## Conclusion

This project demonstrates practical SQL skills including data cleaning, aggregation, filtering, grouping, and business reporting. It provides valuable insights into customer behavior, sales trends, and category performance using a retail sales dataset.
