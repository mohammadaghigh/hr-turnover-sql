-- What share of staff left each year?
-- Turnover = people who left / average headcount, with headcount taken on the first day of each month.
WITH RECURSIVE months(day) AS (
    SELECT '2023-01-01'
    UNION ALL
    SELECT date(day, '+1 month') FROM months WHERE day < '2025-12-01'
),
headcount AS (
    SELECT m.day, COUNT(e.employee_id) AS people
    FROM months m
    LEFT JOIN employees e ON e.hire_date <= m.day AND (e.exit_date IS NULL OR e.exit_date >= m.day)
    GROUP BY m.day
),
average AS (
    SELECT substr(day, 1, 4) AS year, AVG(people) AS average_headcount FROM headcount GROUP BY 1
),
leavers AS (
    SELECT substr(exit_date, 1, 4) AS year, COUNT(*) AS people_left FROM employees WHERE exit_date IS NOT NULL GROUP BY 1
)
SELECT a.year, ROUND(a.average_headcount) AS average_headcount, l.people_left,
       ROUND(100.0 * l.people_left / a.average_headcount, 1) AS turnover_pct
FROM average a
JOIN leavers l ON l.year = a.year
ORDER BY a.year;
