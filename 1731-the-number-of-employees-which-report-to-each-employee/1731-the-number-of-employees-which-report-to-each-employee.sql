# Write your MySQL query statement below
SELECT m.employee_id, m.name, COUNT(e.reports_to) as reports_count, ROUND(AVG(e.age)) as average_age
FROM Employees e 
LEFT JOIN employees m 
ON e.reports_to = m.employee_id
WHERE e.reports_to is not null
GROUP BY e.reports_to
ORDER BY employee_id