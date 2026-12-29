
-- TASK 6: WINDOW FUNCTIONS AND OVER() CLAUSE

USE RetailManagementDB;

-- QUESTION 35: EMPLOYEE SALARY WITH DEPARTMENT AVERAGE

SELECT employee_name, department, salary,
       AVG(salary) OVER(PARTITION BY department) AS avg_salary
FROM Employees;


-- QUESTION 36: RANK PRODUCTS BASED ON PRICE

SELECT product_name, price,
       RANK() OVER(ORDER BY price DESC) AS price_rank
FROM Products;


-- QUESTION 37: DENSE RANK EMPLOYEES BASED ON SALARY

SELECT employee_name, department, salary,
       DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM Employees;


-- QUESTION 38: RUNNING TOTAL REVENUE

SELECT payment_id, payment_date, amount,
       SUM(amount) OVER(ORDER BY payment_date, payment_id) AS running_total
FROM Payments;


-- QUESTION 39: LATEST ORDER OF EACH CUSTOMER

SELECT customer_id, order_id, order_date
FROM
(
    SELECT customer_id, order_id, order_date,
           ROW_NUMBER() OVER(
               PARTITION BY customer_id
               ORDER BY order_date DESC, order_id DESC
           ) AS row_num
    FROM Orders
) AS latest_orders
WHERE row_num = 1;


-- QUESTION 40: RANK PRODUCTS WITHIN EACH CATEGORY

SELECT product_name, category, price,
       RANK() OVER(
           PARTITION BY category
           ORDER BY price DESC
       ) AS category_rank
FROM Products;


-- QUESTION 41: COMPARE MONTHLY REVENUE USING LAG()

WITH MonthlyRevenue AS
(
    SELECT YEAR(payment_date) AS order_year,
           MONTH(payment_date) AS order_month,
           SUM(amount) AS total_revenue
    FROM Payments
    GROUP BY YEAR(payment_date), MONTH(payment_date)
)
SELECT order_year, order_month, total_revenue,
       LAG(total_revenue) OVER(
           ORDER BY order_year, order_month
       ) AS previous_month_revenue
FROM MonthlyRevenue;


