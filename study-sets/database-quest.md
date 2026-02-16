# Database Quest - Problem Index

This study set lists all SQL problems included in LeetCode’s **Database Quest**.  
Each entry links to the canonical solution stored in the `/problems/` directory.

---

## Problem List
### [0175 - combine two tables](../problems/0175-combine-two-tables.sql)
left join person with address to return each person’s name along with city and state, producing nulls when no matching address exists.
### [0181 - employees earning more than their managers](../problems/0181-employees-earning-more-than-their-managers.sql)
compare each employee’s salary to their manager’s using a self‑join filter, returning those whose salary exceeds their manager’s.
### [0620 - not boring movies](../problems/0620-not-boring-movies.sql)
return movies with odd ids whose description is not 'boring', ordering results by rating in descending order.
### [0584 - find customer referee](../problems/0584-find-customer-referee.sql)
return customers who were not referred by customer 2, including those with no referee, using a simple null check and inequality filter.
### [1979 - employees whose manager left the company](../problems/1978-employees-whose-manager-left-the-company.sql)
return employees earning under 30000 whose manager_id no longer appears in the employees table, indicating the manager has left the company.
### [0596 - classes with at least 5 students](../problems/0596-classes-with-at-least-5-students.sql)
group by class and filter with having count(class) > 4 to return only classes with at least five enrolled students.
### [1193 - monthly transactions i](../problems/1193-monthly-transactions-i.sql)
aggregate transactions by month and country, counting total and approved transactions and summing their amounts using conditional aggregation.
### [1141 - user activity for the past 30 days i](../problems/1141-user-activity-for-the-past-30-days-i.sql)
count distinct users active on each date within the 30‑day window ending 2019‑07‑27, grouping by activity_date and ordering chronologically.
### [1280 - students and examinations](../problems/1280-students-and-examinations.sql)
cross‑join students with subjects to ensure full coverage, left‑join examinations to count attendance per subject, and group by student and subject.
### [1045 - customers who bought all products](../problems/1045-customers-who-bought-all-products.sql)
group by customer and compare their distinct purchased product count to the total number of products to find those who bought everything.
### [0608 - tree node](../problems/0608-tree-node.sql)
classify each node as root, inner, or leaf by checking for null parent ids and whether the node appears as a parent of others.
### [1341 - movie rating](../problems/1341-movie-rating.sql)
rank users by number of ratings (breaking ties lexicographically) and rank movies by average rating in february 2020, returning the top result from each query.
### [0262 - trips and users](../problems/0262-trips-and-users.sql)
compute daily cancellation rates for trips where both client and driver are unbanned, counting cancellations via a case expression and dividing by total unbanned requests.
### [0178 - rank scores](../problems/0178-rank-scores.sql)
use dense_rank over scores ordered descending to assign ranks without gaps, then return score–rank pairs.
### [0180 - consecutive numbers](../problems/0180-consecutive-numbers.sql)
use lag to compare each value with its previous two rows and return numbers that appear at least three times consecutively.
