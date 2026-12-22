-- In which year of employment do people leave most often?
-- Counting leavers alone is misleading, because more people reach year one than year five.
-- So leavers are divided by the time everyone spent in that year of employment, inside the observed period.
WITH bands(band, from_day, to_day) AS (
    VALUES ('1. first year', 0, 365), ('2. second year', 365, 730),
           ('3. third to fifth year', 730, 1825), ('4. later', 1825, 99999)
),
person AS (
    SELECT employee_id, exit_date,
           MAX(0, julianday('2023-01-01') - julianday(hire_date))                  AS seen_from,
           julianday(COALESCE(exit_date, '2025-12-31')) - julianday(hire_date)     AS seen_to
    FROM employees
)
SELECT b.band AS employment_year,
       SUM(p.exit_date IS NOT NULL AND p.seen_to >= b.from_day AND p.seen_to < b.to_day)          AS people_left,
       ROUND(SUM(MAX(0, MIN(p.seen_to, b.to_day) - MAX(p.seen_from, b.from_day))) / 365.25)       AS person_years,
       ROUND(100.0 * SUM(p.exit_date IS NOT NULL AND p.seen_to >= b.from_day AND p.seen_to < b.to_day)
             / (SUM(MAX(0, MIN(p.seen_to, b.to_day) - MAX(p.seen_from, b.from_day))) / 365.25), 1) AS exits_per_100_person_years
FROM bands b
CROSS JOIN person p
GROUP BY b.band
ORDER BY b.band;
