"""Create the synthetic employee data used in this project.

A fictional company, observed from 2023-01-01 to 2025-12-31. Each employee has a monthly
chance of resigning that depends on tenure, overtime, pay position and manager changes.
Everything is random and seeded, so the file is the same on every run.
"""
from pathlib import Path

import numpy as np
import pandas as pd

SEED = 7
START, END = pd.Timestamp("2023-01-01"), pd.Timestamp("2025-12-31")
OUT = Path(__file__).parent / "data"

# share of staff, mean monthly overtime hours, median salary
DEPARTMENTS = {
    "Operations": (0.34, 15, 31000),
    "Customer Support": (0.22, 13, 27000),
    "Sales": (0.18, 10, 36000),
    "Technology": (0.16, 8, 52000),
    "Finance and HR": (0.10, 6, 39000),
}


def simulate(rng, n=1600):
    names = list(DEPARTMENTS)
    department = rng.choice(names, size=n, p=[DEPARTMENTS[d][0] for d in names])
    already_here = rng.random(n) < 0.58
    hire = np.where(
        already_here,
        START.to_datetime64() - (rng.gamma(1.8, 620, n)).astype("timedelta64[D]"),
        START.to_datetime64() + rng.integers(0, (END - START).days, n).astype("timedelta64[D]"),
    )
    hire = pd.Series(pd.to_datetime(hire)).dt.normalize()

    overtime = np.round(rng.gamma(3, np.array([DEPARTMENTS[d][1] for d in department]) / 3), 1)
    compa = np.round(np.clip(rng.normal(1.0, 0.11, n), 0.72, 1.32), 2)   # salary / median of the role
    salary = np.round(np.array([DEPARTMENTS[d][2] for d in department]) * compa * rng.lognormal(0, 0.12, n), -2)
    manager_changes = rng.poisson(0.7, n)

    exit_date = np.full(n, np.datetime64("NaT"), dtype="datetime64[ns]")
    for i in range(n):
        day = max(hire[i], START)
        while day <= END:
            tenure = (day - hire[i]).days / 30.4
            log_hazard = -4.75
            log_hazard += 0.95 if tenure < 12 else (0.25 if tenure < 24 else -0.25)
            log_hazard += 0.045 * (overtime[i] - 11)
            log_hazard += -3.0 * (compa[i] - 1)
            log_hazard += 0.22 * manager_changes[i]
            if rng.random() < np.exp(log_hazard):
                leave = day + pd.Timedelta(days=int(rng.integers(0, 30)))
                if leave <= END:
                    exit_date[i] = leave.to_datetime64()
                break
            day += pd.Timedelta(days=30)

    return pd.DataFrame(
        {
            "employee_id": np.arange(1, n + 1),
            "department": department,
            "hire_date": hire,
            "exit_date": exit_date,
            "salary_eur": salary.astype(int),
            "pay_ratio": compa,
            "overtime_hours_month": overtime,
            "manager_changes": manager_changes,
        }
    )


if __name__ == "__main__":
    OUT.mkdir(exist_ok=True)
    df = simulate(np.random.default_rng(SEED))
    df.to_csv(OUT / "employees.csv", index=False, date_format="%Y-%m-%d")
    print(len(df), "employees,", df["exit_date"].notna().sum(), "left")
