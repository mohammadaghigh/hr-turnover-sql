# Results

Written by `run.py`. All data is synthetic.

## What share of staff left each year?

[queries/01_turnover_by_year.sql](queries/01_turnover_by_year.sql)

| year | average_headcount | people_left | turnover_pct |
| --- | --- | --- | --- |
| 2023 | 930 | 170 | 18.3 |
| 2024 | 992 | 168 | 16.9 |
| 2025 | 1054 | 150 | 14.2 |

## In which year of employment do people leave most often?

[queries/02_when_do_people_leave.sql](queries/02_when_do_people_leave.sql)

| employment_year | people_left | person_years | exits_per_100_person_years |
| --- | --- | --- | --- |
| 1. first year | 199 | 525 | 37.9 |
| 2. second year | 69 | 422 | 16.4 |
| 3. third to fifth year | 144 | 1238 | 11.6 |
| 4. later | 76 | 797 | 9.5 |

## Do people with more overtime leave more often?

[queries/03_overtime_and_exits.sql](queries/03_overtime_and_exits.sql)

| overtime | employees | people_left | exits_per_100_person_years |
| --- | --- | --- | --- |
| 1. under 5 hours | 261 | 62 | 11.9 |
| 2. 5 to under 10 | 535 | 140 | 13.5 |
| 3. 10 to under 15 | 379 | 107 | 14.4 |
| 4. 15 or more | 425 | 179 | 26.2 |

## Which departments lost the most people in 2025, and what did they earn compared with those who stayed?

[queries/04_departments.sql](queries/04_departments.sql)

| department | employed_in_2025 | people_left | left_pct | pay_ratio_left | pay_ratio_stayed |
| --- | --- | --- | --- | --- | --- |
| Finance and HR | 133 | 21 | 15.8 | 0.99 | 1.01 |
| Sales | 230 | 30 | 13 | 0.97 | 1.01 |
| Operations | 410 | 51 | 12.4 | 0.96 | 1.01 |
| Customer Support | 276 | 30 | 10.9 | 0.99 | 1 |
| Technology | 213 | 18 | 8.5 | 1 | 1.02 |

## Which departments have the most current staff with several warning signs?

[queries/05_who_to_talk_to_first.sql](queries/05_who_to_talk_to_first.sql)

| department | current_staff | no_sign | one_sign | two_or_more | two_or_more_pct |
| --- | --- | --- | --- | --- | --- |
| Operations | 359 | 139 | 153 | 67 | 18.7 |
| Customer Support | 246 | 90 | 116 | 40 | 16.3 |
| Sales | 200 | 97 | 71 | 32 | 16 |
| Technology | 195 | 106 | 69 | 20 | 10.3 |
| Finance and HR | 112 | 70 | 31 | 11 | 9.8 |
