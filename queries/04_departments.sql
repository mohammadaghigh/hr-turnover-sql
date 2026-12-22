-- Which departments lost the most people in 2025, and what did they earn compared with those who stayed?
WITH staff AS (
    SELECT department, pay_ratio, exit_date IS NOT NULL AS left_in_2025
    FROM employees
    WHERE exit_date IS NULL OR exit_date >= '2025-01-01'
)
SELECT department, COUNT(*) AS employed_in_2025, SUM(left_in_2025) AS people_left,
       ROUND(100.0 * SUM(left_in_2025) / COUNT(*), 1)          AS left_pct,
       ROUND(AVG(CASE WHEN left_in_2025 = 1 THEN pay_ratio END), 2) AS pay_ratio_left,
       ROUND(AVG(CASE WHEN left_in_2025 = 0 THEN pay_ratio END), 2) AS pay_ratio_stayed
FROM staff
GROUP BY department
ORDER BY left_pct DESC;
