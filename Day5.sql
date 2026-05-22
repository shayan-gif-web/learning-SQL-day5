CREATE TABLE customers (
  customer_id  INTEGER,
  name         TEXT,
  city         TEXT,
  country      TEXT,
  age          INTEGER,
  signup_date  TEXT,
  plan         TEXT,
  total_spent  REAL
);
--putting values in table
INSERT INTO customers VALUES
(1,  'Ali Hassan',      'Karachi',   'Pakistan', 28, '2023-01-15', 'Pro',   4200.00),
(2,  'Sara Ahmed',      'Lahore',    'Pakistan', 34, '2023-03-22', 'Basic', 980.50),
(3,  'James Carter',    'London',    'UK',       41, '2022-11-08', 'Pro',   8750.00),
(4,  'Priya Sharma',    'Mumbai',    'India',    25, '2024-01-30', 'Basic', 320.00),
(5,  'Omar Farooq',     'Islamabad', 'Pakistan', 30, '2023-07-14', 'Pro',   6100.00),
(6,  'Liu Wei',         'Beijing',   'China',    38, '2022-09-01', 'Enterprise', 22000.00),
(7,  'Ana Souza',       'Sao Paulo', 'Brazil',   29, '2023-05-19', 'Basic', 750.00),
(8,  'Nina Petrov',     'Moscow',    'Russia',   45, '2022-12-03', 'Pro',   5400.00),
(9,  'Zain Malik',      'Lahore',    'Pakistan', 22, '2024-02-10', 'Basic', 150.00),
(10, 'Emma Wilson',     'New York',  'USA',      36, '2023-08-27', 'Enterprise', 18500.00);

SELECT * FROM customers;
--basic group by
SELECT country, COUNT(*) AS count_customers FROM customers GROUP BY country
ORDER BY count_customers DESC;
--group by with sum
SELECT plan, SUM(total_spent) AS total_revenue FROM customers
GROUP BY plan ORDER BY Total_revenue DESC;
--group by with avg 
SELECT country, ROUND(AVG(age),1) AS avg_age FROM customers 
GROUP BY country;
--having with group by
SELECT country, COUNT(*) AS customers FROM customers
GROUP BY country HAVING COUNT(*) > 1;
-- having with sum
SELECT plan, SUM(total_spent) AS total_revenue FROM customers 
GROUP BY plan 
HAVING SUM(total_spent) > 10000;
-- where + group by togethar
SELECT plan, COUNT(*) AS customers, SUM(total_spent) AS total_revenue
FROM customers WHERE age < 35 GROUP BY plan;
--full pipeline
SELECT plan, COUNT(*) AS customers, SUM(total_spent) AS total_revenue, AVG(total_spent) AS average_spend,
MIN(total_spent) AS min_spend, MAX(total_spent) AS max_spend FROM customers GROUP BY plan ORDER BY total_revenue DESC;
--business question
SELECT country, COUNT(*) AS total_customers, SUM(total_spent) AS total_revenue, AVG(total_spent) AS avg_spend,
MAX(total_spent) AS max_spend FROM customers GROUP BY country HAVING AVG(total_spent) > 3000 ORDER BY total_revenue DESC;