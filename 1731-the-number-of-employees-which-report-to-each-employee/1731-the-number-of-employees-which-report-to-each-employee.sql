SELECT es.employee_id,
       es.name,
       COUNT(e.employee_id) AS reports_count,
       ROUND(AVG(e.age)) AS average_age
FROM Employees e
JOIN Employees es
ON e.reports_to = es.employee_id
GROUP BY es.employee_id, es.name
ORDER BY es.employee_id;