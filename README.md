# Who leaves, and when? Staff turnover in SQL

A company of about 1,000 people loses 150 to 170 of them a year. The yearly percentage says how many, but not what to do about it. These five queries look for the point where HR can still act.

| Question | Short answer | SQL used |
| --- | --- | --- |
| [What share of staff left each year?](queries/01_turnover_by_year.sql) | 18.3%, 16.9% and 14.2% | recursive calendar |
| [When do people leave?](queries/02_when_do_people_leave.sql) | In the first year, more than twice as often as in the second | time at risk |
| [Do people with more overtime leave more often?](queries/03_overtime_and_exits.sql) | From 15 hours a month, yes: 26 exits per 100 person-years against 12 to 14 | exits per year of employment |
| [Which departments lost the most people in 2025?](queries/04_departments.sql) | Operations by number (51), Finance and HR by share (15.8%) | conditional averages |
| [Where should HR talk to people first?](queries/05_who_to_talk_to_first.sql) | Operations: 67 people with two or more warning signs | adding up conditions |

The full results are in [RESULTS.md](RESULTS.md).

## Why not just count the leavers?

A plain count makes long-serving staff look risky, because they have been around longer and had more time to leave. Queries 2 and 3 divide the exits by the time people actually worked there. "37.9 exits per 100 person-years" means that 100 people in their first year, watched for a full year, would lose about 38.

## What I would tell HR

Start with the first year and with people who do 15 or more hours of overtime. The queries show who leaves more often. They do not prove that overtime is the reason.

## Run it

You only need Python. This creates the database, runs every query and writes RESULTS.md again:

```
python run.py
```

The queries are written for SQLite, so nobody has to install a server. In SQL Server, `julianday` becomes `DATEDIFF`; in PostgreSQL it is a simple subtraction.

## About the data

The employees are not real. `make_data.py` generates them, with the first-year and overtime effects built in, so I could check whether the queries find them. The same data is in my [Power BI report](https://github.com/mohammadaghigh/hr-turnover-power-bi) and my [Python analysis](https://github.com/mohammadaghigh/employee-turnover-analysis).
