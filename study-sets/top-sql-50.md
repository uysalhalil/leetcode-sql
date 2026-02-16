# Top SQL 50 - Problem Index

This study set lists all SQL problems included in LeetCode’s **Top SQL 50** study plan.  
Each entry links to the canonical solution stored in the `/problems/` directory.

---

## Problem List

### [1757 - recyclable and low fat products](../problems/1757-recyclable-and-low-fat-products.sql)
return product ids where both low_fats and recyclable flags are 'Y', using a simple two‑column filter.
### [0584 - find customer referee](../problems/0584-find-customer-referee.sql)
filter customers based on their referee relationship. return customers whose referee_id is either null or not equal to 2. this problem reinforces simple filtering logic and highlights how null values interact with comparison operators.
### [0595 - big countries](../problems/0595-big-countries.sql)
select countries that qualify as “big” by checking whether their area or population exceeds given thresholds. this problem demonstrates how to combine multiple comparison conditions using logical or to broaden selection criteria.
### [1148 - article views i](../problems/1148-article-views-i.sql)
identify authors who viewed their own articles by comparing author_id and viewer_id. this problem emphasizes distinct selection and teaches how to detect self-referential records within a single table.
### [1683 - invalid tweets](../problems/1683-invalid-tweets.sql)
return tweets whose content exceeds 15 characters. this problem focuses on string-length validation and reinforces how to apply built-in functions to enforce constraints on text fields.
### [1378 - replace employee id with the unique identifier](../problems/1378-replace-employee-id-with-the-unique-identifier.sql)
join employees with their unique identifiers, returning null when no match exists. this problem demonstrates right joins and highlights how to preserve all rows from one table while optionally enriching them with related data.
### [1068 - product sales analysis i](../problems/1068-product-sales-analysis-i.sql)
join sales with product information to display product names alongside yearly pricing data. this problem reinforces basic inner joins and shows how to combine transactional and reference tables to produce meaningful output.
### [1581 - customer who visited but did not make any transactions](../problems/1581-customer-who-visited-but-did-not-make-any-transactions.sql)
detect customers who visited but have no matching transaction records by left joining visits with transactions. this problem teaches how to identify missing related data using null checks after an outer join.
### [0197 - rising temperature](../problems/0197-rising-temperature.sql)
compare each day’s temperature with the previous day to find rising-temperature events. this problem demonstrates self-joins on date offsets and reinforces temporal comparisons in SQL.
### [1661 - average time of process per machine](../problems/1661-average-time-of-process-per-machine.sql)
compute the average processing time per machine by pairing start and end activity records. this problem highlights self-joins, timestamp arithmetic, and aggregation to derive performance metrics.
### [0577 - employee bonus](../problems/0577-employee-bonus.sql)
return employees whose bonus is either missing or below a threshold by left joining employee and bonus tables. this problem reinforces null handling and conditional filtering after outer joins.
### [1280 - students and examinations](../problems/1280-students-and-examinations.sql)
generate all student–subject combinations using a cross join, then left join examinations to count how many times each student attended each exam. this problem reinforces cross joins for full grids, left joins for optional matches, and grouping to aggregate attendance counts.
### [0570 - managers with at least 5 direct reports](../problems/0570-managers-with-at-least-5-direct-reports.sql)
identify managers who have five or more employees reporting directly to them. this problem reinforces grouping by managerId, using having to filter aggregated results, and applying a subquery to retrieve the corresponding manager names.
### [1934 - confirmation rate](../problems/1934-confirmation-rate.sql)
compute each user’s confirmation rate by counting confirmed actions and dividing by total confirmation requests. users with no requests receive a rate of zero. this problem reinforces conditional aggregation, null-safe division, and left joins to ensure all signup users appear in the result.
### [0620 - not boring movies](../problems/0620-not-boring-movies.sql)
return movies whose id is odd and whose description is not “boring.” this problem reinforces boolean filtering with modulo arithmetic and string comparison, followed by ordering results by rating in descending order.
### [1251 - average selling price](../problems/1251-average-selling-price.sql)
calculate each product’s average selling price by multiplying units sold by the applicable price during the date range, summing total revenue, and dividing by total units. products with no sales return zero. this problem reinforces left joins with date‑range conditions and numeric aggregation with rounding.
### [1075 - project employees i](../problems/1075-project-employees-i.sql)
compute the average experience of employees assigned to each project by joining project records with employee details. this problem reinforces inner joins and group‑by aggregation, along with rounding numeric results to two decimal places.
### [1633 - percentage of users attended a contest](../problems/1633-percentage-of-users-attended-a-contest.sql)
calculate the percentage of all users who registered for each contest by dividing each contest’s registration count by the total number of users. the result is rounded to two decimals and sorted by percentage descending, then contest_id ascending. this problem reinforces scalar subqueries, aggregation, and multi‑column ordering.
### [1211 - queries quality and percentage](../problems/1211-queries-quality-and-percentage.sql)
compute each query_name’s quality by averaging rating/position across all its rows. also calculate the percentage of poor queries (rating < 3) using conditional aggregation. this problem reinforces grouped averages, case expressions inside aggregates, and rounding numeric results.
### [1193 - monthly transactions i](../problems/1193-monthly-transactions-i.sql)
aggregate transactions by month and country, counting total transactions and approved ones, and summing their amounts. this problem reinforces date formatting with to_char, conditional aggregation using case, and grouping by multiple dimensions.
### [1174 - immediate food delivery ii](../problems/1174-immediate-food-delivery-ii.sql)
determine the percentage of customers whose first order was delivered immediately. this is done by identifying each customer’s earliest order, checking whether its preferred delivery date matches the order date, and computing the ratio of immediate first orders to all first orders. the result is rounded to two decimals.
### [2356 - number of unique subjects taught by each teacher](../problems/2356-number-of-unique-subjects-taught-by-each-teacher.sql)
count how many distinct subjects each teacher teaches, regardless of department. this problem reinforces grouping by teacher_id and using distinct inside aggregate functions to avoid double‑counting subjects taught in multiple departments.
### [1141 - user activity for the past 30 days i](../problems/1141-user-activity-for-the-past-30-days-i.sql)
count distinct users active on each day within the 30‑day window ending 2019‑07‑27. this problem reinforces date filtering, distinct aggregation, and grouping by activity_date to compute daily active users.
### [1070 - product sales analysis iii](../problems/1070-product-sales-analysis-iii.sql)
identify each product’s earliest year of sale, then return all sales entries from that first year. this problem reinforces grouping to find minimum values and joining back to retrieve the full matching rows.
### [0596 - classes with at least 5 students](../problems/0596-classes-with-at-least-5-students.sql)
group students by class and return only those classes whose enrollment count is five or more. this problem reinforces basic aggregation with group by and filtering aggregated results using having.
### [1729 - find followers count](../problems/1729-find-followers-count.sql)
count how many followers each user has by grouping on user_id and aggregating follower_id values. this problem reinforces simple group-by aggregation and ordering results in ascending user_id order.
### [0619 - biggest single number](../problems/0619-biggest-single-number.sql)
find numbers that appear exactly once using a grouped having filter, then return the maximum of those single‑occurrence values. reinforces grouping, filtering, and simple aggregation patterns.
### [1045 - customers who bought all products](../problems/1045-customers-who-bought-all-products.sql)
identify customers whose distinct purchased product count matches the total number of products. uses grouping, distinct aggregation, and a scalar subquery to enforce the “bought everything” condition.
### [1731 - the number of employees which report to each employee](../problems/1731-the-number-of-employees-which-report-to-each-employee.sql)
use a self‑join to match managers with their direct reports, then aggregate report counts and average ages. reinforces join‑back patterns, grouped aggregation, and ordered output.
### [1789 - primary department for each employee](../problems/1789-primary-department-for-each-employee.sql)
return each employee’s primary department by selecting rows flagged as primary or, for employees with only one department, returning their sole department. reinforces conditional filtering and grouped existence checks.
### [0610 - triangle judgement](../problems/0610-triangle-judgement.sql)
apply triangle inequality rules using a case expression to determine whether three segment lengths can form a valid triangle.
### [0180 - consecutive numbers](../problems/0180-consecutive-numbers.sql)
detect values that appear at least three times in a row by comparing each row with its two preceding rows using window lag functions.
### [1164 - product price at a given date](../problems/1164-product-price-at-a-given-date.sql)
determine each product’s price on a target date by joining against the latest price change on or before that date, defaulting to 10 when no prior change exists. reinforces max‑date filtering, left joins, and coalesce.
### [1204 - last person to fit in the bus](../problems/1204-last-person-to-fit-in-the-bus.sql)
accumulate weights in boarding order using a running window sum, then select the last person whose cumulative weight does not exceed the bus limit.
### [1907 - count salary categories](../problems/1907-count-salary-categories.sql)
count accounts in each salary band by applying simple range filters and combining results with union to ensure all categories appear.
### [1978 - employees whose manager left the company](../problems/1978-employees-whose-manager-left-the-company.sql)
select employees earning under 30000 whose manager_id no longer appears in the employees table, indicating the manager has left. uses a simple anti-join pattern with a not‑in subquery.
### [0626 - exchange seats](../problems/0626-exchange-seats.sql)
swap each pair of consecutive seat ids using modulo logic and a case expression, leaving the final row unchanged when the count is odd. reinforces conditional transforms and ordered output.
### [1341 - movie rating](../problems/1341-movie-rating.sql)
find the user who rated the most movies using a rank over grouped counts, then find the highest‑rated movie in february 2020 by ranking average ratings. demonstrates window ranking, grouped aggregation, and unioning two result sets.
### [1321 - restaurant growth](../problems/1321-restaurant-growth.sql)
compute a 7‑day moving window of daily revenue using window sums and window averages, after aggregating transactions by date. output begins once a full 7‑day window exists.
### [0602 - friend requests ii who has the most friends](../problems/0602-friend-requests-ii-who-has-the-most-friends.sql)
count friendships bidirectionally by unioning requester and accepter roles, aggregating totals per user, and selecting the highest friend count.
### [0585 - investments in 2016](../problems/0585-investments-in-2016.sql)
sum tiv_2016 for policyholders whose tiv_2015 value appears more than once and whose location pair (lat, lon) is unique. combines grouped filters on two different attributes to isolate qualifying records.
### [0185 - department top three salaries](../problems/0185-department-top-three-salaries.sql)
use dense_rank partitioned by department to identify employees whose salaries fall within the top three unique values per department, then filter to those ranked 1–3.
### [1667 - fix names in a table](../problems/1667-fix-names-in-a-table.sql)
normalize names by uppercasing the first character and lowercasing the remainder using string slicing and concatenation.
### [1527 - patients with a condition](../problems/1527-patients-with-a-condition.sql)
filter patients whose conditions field contains any code beginning with the diab1 prefix, using simple like‑based pattern matching.
### [0196 - delete duplicate emails](../problems/0196-delete-duplicate-emails.sql)
remove duplicate email rows by keeping only the smallest id per email, using a grouped subquery to identify the canonical record.
### [0176 - second highest salary](../problems/0176-second-highest-salary.sql)
use dense_rank over salaries in descending order to identify the second distinct value, returning null when no such rank exists.
### [1484 - group sold products by the date](../problems/1484-group-sold-products-by-the-date.sql)
group sales by date, count distinct products, and build a lexicographically ordered comma‑separated list using string_agg with distinct.
### [1327 - list the products ordered in a period](../problems/1327-list-the-products-ordered-in-a-period.sql)
sum units ordered per product within a february 2020 date window, then filter to those reaching at least 100 units. demonstrates date‑range filtering, joins, grouping, and having.
### [1517 - find users with valid e-mails](../problems/1517-find-users-with-valid-e-mails.sql)
validate emails using a regex that enforces a letter‑starting prefix with allowed characters and the exact @leetcode.com domain.

