-- Which departments have the most current staff with several warning signs?
-- Warning signs: first year, 15+ hours of overtime a month, pay at least 10% under the median, 2+ manager changes.
WITH signs AS (
    SELECT department,
           (hire_date > '2024-12-31') + (overtime_hours_month >= 15) + (pay_ratio <= 0.90) + (manager_changes >= 2) AS warning_signs
    FROM employees
    WHERE exit_date IS NULL
)
SELECT department, COUNT(*) AS current_staff,
       SUM(warning_signs = 0)  AS no_sign,
       SUM(warning_signs = 1)  AS one_sign,
       SUM(warning_signs >= 2) AS two_or_more,
       ROUND(100.0 * SUM(warning_signs >= 2) / COUNT(*), 1) AS two_or_more_pct
FROM signs
GROUP BY department
ORDER BY two_or_more_pct DESC;
