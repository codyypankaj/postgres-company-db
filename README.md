# Company database in PostgreSQL

A small reporting exercise with fictional payroll data. Three employees work in two departments. A third department has no employees, so it also provides a useful test case.

[Read the schema, sample rows, and both queries](company.sql)

## How many employees are in each department?

A left join keeps every department in the result. Counting employee IDs gives Sales a headcount of zero.

| Department | Headcount |
| --- | ---: |
| Engineering | 2 |
| Design | 1 |
| Sales | 0 |

## Who earns more than their department average?

A window function calculates each department’s average while keeping individual employees in the result. In Engineering, ₹45,000 and ₹55,000 average to ₹50,000. Only Ravi earns more than that average.

| Employee | Department | Monthly salary (INR) | Department average (INR) |
| --- | --- | ---: | ---: |
| Ravi | Engineering | 55,000 | 50,000 |

## Run the example

From the repository folder, run the script in a PostgreSQL database you can connect to. Replace `postgres` with your database name if needed.

```sh
psql -d postgres -v ON_ERROR_STOP=1 -f company.sql
```

The script creates temporary tables, inserts the sample rows, and prints both reports. PostgreSQL removes the temporary tables when the session ends.
