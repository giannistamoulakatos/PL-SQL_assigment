# PL/SQL Assignments – Database Systems II

Semester assignments for the **Database Systems II** course, written in **Oracle PL/SQL**.
The goal of the course was to understand what happens "behind the scenes" of database
programming: stored functions and procedures, user-defined object types, and packages.

![Oracle](https://img.shields.io/badge/Oracle-Database-F80000?logo=oracle&logoColor=white)
![PL/SQL](https://img.shields.io/badge/PL%2FSQL-Stored%20Programs-blue)
![Status](https://img.shields.io/badge/status-coursework-lightgrey)

## Table of Contents

- [Overview](#overview)
- [Technologies](#technologies)
- [Repository Structure](#repository-structure)
- [Assignments](#assignments)
- [Getting Started](#getting-started)
- [Known Issues](#known-issues)
- [Author](#author)

## Overview

The repository contains three assignments of increasing complexity:

| # | Topic | Main concepts |
|---|-------|---------------|
| 1 | Salary bonus calculation | Cursors, stored functions, stored procedures |
| 2 | `timePeriod` object type | Object-relational types, member functions, constructors, Allen's interval relations |
| 3 | `pack_procedure` package | Packages (specification and body), `fold` / `unfold` operations on time periods, CPU time measurement |

## Technologies

- **Oracle Database** (SQL and PL/SQL)
- **Oracle object types** (`CREATE TYPE ... AS OBJECT`, `TYPE BODY`)
- **PL/SQL packages**, cursors, stored procedures and functions
- Any Oracle client: SQL*Plus, Oracle SQL Developer or Oracle Live SQL
- The classic `SCOTT` demo schema (`EMP`, `SALGRADE`, `BONUS`) for Assignment 1

> **Note:** the code targets Oracle PL/SQL, not MySQL.

## Repository Structure

```
.
├── fuct2.sql               # Assignment 1 – function sal_fun
├── prop1.sql               # Assignment 1 – procedure pro_query_1
├── execute.sql             # Assignment 1 – runs the procedure
│
├── definicion_sql1.sql     # Assignment 2 – timePeriod type specification
├── practice_sql2.sql       # Assignment 2 – timePeriod type body
├── ergasia2.sql            # Assignment 2 – full script (type, body, test queries)
│
├── defination_package.sql  # Assignment 3 – pack_procedure specification
├── package_body.sql        # Assignment 3 – pack_procedure body (fold / unfold)
├── ergasia3.sql            # Assignment 3 – full script (specification + body)
├── table_data.sql          # Assignment 3 – sample data (ids 1–10)
│
└── README.md
```

## Assignments

### Assignment 1 – Salary bonus (`fuct2.sql`, `prop1.sql`, `execute.sql`)

Works on the `SCOTT` demo tables.

- **`sal_fun(x NUMBER) RETURN NUMBER`** loops over `SALGRADE`, finds the grade whose
  `LOSAL`–`HISAL` range contains the given salary and applies a grade-based rate:

  | Grade | Rate |
  |-------|------|
  | 1 | 20% |
  | 2 | 15% |
  | 3 | 12% |
  | 4 | 10% |
  | 5 | 2% |

- **`pro_query_1`** iterates over every employee in `EMP`, calls `sal_fun` on their
  salary and inserts the result into the `BONUS` table.
- **`execute.sql`** executes the procedure.

### Assignment 2 – `timePeriod` object type (`definicion_sql1.sql`, `practice_sql2.sql`, `ergasia2.sql`)

Defines an object type `timePeriod (startDate DATE, endDate DATE)` with a custom
constructor and member functions that implement the **13 relations of Allen's interval
algebra**:

| Relation | Inverse |
|----------|---------|
| `precedes` | `is_preceder_by` |
| `meets` | `is_met_by` |
| `overlaps_with` | `is_overlapped` |
| `starts` | `is_started_by` |
| `during` | `contains` |
| `finishes` | `is_finished_by` |
| `is_equal_to` | (itself) |

`ergasia2.sql` also contains small anonymous blocks that experiment with date
arithmetic (subtracting and adding dates) and with calling the `timePeriod` constructor.

### Assignment 3 – `pack_procedure` package (`defination_package.sql`, `package_body.sql`, `ergasia3.sql`, `table_data.sql`)

A package with two procedures that operate on a table of time periods, where each row
has an id (`num1`) and a `timePeriod`:

- **`fold`** merges overlapping time periods that belong to the same id into a single
  period. It prints its execution time (via `dbms_utility.get_cpu_time`), the number of
  distinct ids and the number of merged periods.
- **`unfold`** does the opposite: it expands each time period into one row per day and
  prints its execution time.

`table_data.sql` provides sample data: roughly 90 time periods across ids 1–10,
covering 2021–2023, including overlapping and non-overlapping periods.

## Getting Started

### Prerequisites

- Access to an Oracle Database instance (for example Oracle XE) or Oracle Live SQL
- A client such as SQL Developer or SQL*Plus
- For Assignment 1: the `SCOTT` demo schema (`EMP`, `SALGRADE`, `BONUS`)

### Running the scripts

Run each assignment in the order below, from your SQL client:

**Assignment 1**
```sql
@fuct2.sql
@prop1.sql
@execute.sql
```

**Assignment 2**
```sql
@definicion_sql1.sql     -- type specification
@practice_sql2.sql       -- type body
```
or run `@ergasia2.sql` for the complete script.

**Assignment 3**
```sql
@defination_package.sql  -- package specification
@package_body.sql        -- package body
@table_data.sql          -- sample data
```
Then run the procedures with server output enabled:
```sql
SET SERVEROUTPUT ON;
EXECUTE pack_procedure.fold;
EXECUTE pack_procedure.unfold;
```

## Known Issues

This is student coursework and some scripts do not compile or run correctly yet.
Planned fixes:

- **Assignment 1:** `sal_fun` computes `sal_rate` but returns `x`; `execute.sql` calls
  `prop_query_1` while the procedure is named `pro_query_1`; the `THEN` keyword in
  `fuct2.sql` is typed with Greek letters; the insert into `BONUS` does not match the
  table's columns.
- **Assignment 2:** member functions declare a `timePeriod number` parameter instead of a
  `timePeriod` argument, and the body refers to undeclared `X` and `Y` variables instead
  of `SELF` and the parameter. The method name `precendes` is misspelled, and the test
  queries use `return` outside of a function.
- **Assignment 3:** the package specification and body are not yet consistent, variables
  such as `stime` and `counter` are not declared, `dbms_utility` is misspelled, and
  `unfold` is nested inside `fold`. The DDL for the table the package works on is not
  included in the repository.

## Author

**Giannis Tamoulakatos** – [@giannistamoulakatos](https://github.com/giannistamoulakatos)
