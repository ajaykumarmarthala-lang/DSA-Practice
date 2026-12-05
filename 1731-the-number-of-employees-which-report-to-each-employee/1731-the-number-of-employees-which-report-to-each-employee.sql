WITH EmployeeInfo AS (
    SELECT
        reports_to,
        COUNT(*) AS reports_count,
        ROUND(AVG(age)) AS average_age
    FROM Employees
    WHERE reports_to IS NOT NULL
    GROUP BY reports_to
)
SELECT
    m.employee_id,
    m.name,
    e.reports_count,
    e.average_age
FROM EmployeeInfo e
JOIN Employees m
ON m.employee_id = e.reports_to
ORDER BY m.employee_id;