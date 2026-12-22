-- Do people with more overtime leave more often?
WITH person AS (
    SELECT CASE WHEN overtime_hours_month < 5  THEN '1. under 5 hours'
                WHEN overtime_hours_month < 10 THEN '2. 5 to under 10'
                WHEN overtime_hours_month < 15 THEN '3. 10 to under 15'
                ELSE                                '4. 15 or more' END AS overtime,
           exit_date IS NOT NULL AS has_left,
           (julianday(COALESCE(exit_date, '2025-12-31')) - MAX(julianday(hire_date), julianday('2023-01-01'))) / 365.25 AS years
    FROM employees
)
SELECT overtime, COUNT(*) AS employees, SUM(has_left) AS people_left,
       ROUND(100.0 * SUM(has_left) / SUM(years), 1) AS exits_per_100_person_years
FROM person
GROUP BY overtime
ORDER BY overtime;
