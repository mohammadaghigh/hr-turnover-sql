-- HR: one row per employee, observed from 2023-01-01 to 2025-12-31
CREATE TABLE employees (
    employee_id          INTEGER PRIMARY KEY,
    department           TEXT NOT NULL,
    hire_date            TEXT NOT NULL,
    exit_date            TEXT,             -- empty while the person still works here
    salary_eur           INTEGER NOT NULL,
    pay_ratio            REAL NOT NULL,    -- salary divided by the median for the role
    overtime_hours_month REAL NOT NULL,
    manager_changes      INTEGER NOT NULL
);
