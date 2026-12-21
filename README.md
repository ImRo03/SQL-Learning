# SQL Learning Practice – MySQL

A hands-on SQL practice repository covering 12 foundational and intermediate SQL topics using **MySQL 8.0+** and **MySQL Workbench**.

The repository contains one self-contained SQL script. It creates a small practice database, inserts sample student and course records, and demonstrates SQL queries topic by topic. The goal is to build confidence with writing, reading, and understanding SQL queries for data analysis and interview preparation.

## Repository Contents

| File | Description |
|---|---|
| `SQL_Learning_Practice_All_12_Topics.sql` | Creates the practice database and sample tables, then contains examples and exercises for all 12 topics. |

## Topics Covered

| # | Topic | What is Practised |
|---:|---|---|
| 1 | SELECT, FROM, DISTINCT | Retrieving columns and rows; selecting unique values |
| 2 | WHERE | Filtering records using conditions |
| 3 | AND, OR, NOT | Combining and negating conditions |
| 4 | IN, BETWEEN, LIKE | Filtering with value lists, ranges, and text patterns |
| 5 | ORDER BY, LIMIT | Sorting query results and limiting returned rows |
| 6 | Aggregate Functions | COUNT, SUM, AVG, MIN, and MAX |
| 7 | GROUP BY, HAVING | Grouping records and filtering aggregated results |
| 8 | JOINS | INNER JOIN, LEFT JOIN, and RIGHT JOIN |
| 9 | CASE WHEN | Creating conditional categories and labels |
| 10 | NULL Handling | IS NULL, IS NOT NULL, IFNULL, and understanding NULLs in joined results |
| 11 | Subqueries | Nested queries, comparison and membership conditions, and correlated subqueries |
| 12 | CTEs and Window Functions | Common Table Expressions, ROW_NUMBER, RANK, DENSE_RANK, PARTITION BY, and aggregate window functions |

## Practice Dataset

The script creates a database named `interview_practice` with two tables:

### `students`

Contains 8 sample student records with these columns:

- `id` – student identifier
- `name` – student name
- `city` – city
- `age` – age
- `marks` – marks

### `student_courses`

Contains course records with these columns:

- `student_id` – student identifier
- `course_name` – course name

The sample data intentionally includes:
- Student ID `8` in the `students` table without a matching course record.
- Student ID `9` in the `student_courses` table without a matching student record.

These unmatched records are included to practise JOIN behaviour and identify NULL values in query results. The dataset is a small learning dataset created in the SQL script; it is not a real-world business dataset.

## Requirements

- MySQL Server **8.0 or later**
- MySQL Workbench (or another MySQL client that supports running SQL scripts)

MySQL 8.0+ is required for the CTE and window-function examples.

## How to Run

1. Clone or download this repository.
2. Open MySQL Workbench and connect to your MySQL Server.
3. Open `SQL_Learning_Practice_All_12_Topics.sql` in Workbench.
4. Review the script's safety note before executing it.
5. Execute the script from the beginning.
6. The script creates and selects the `interview_practice` database, creates the two sample tables, inserts the records, and runs the practice queries.
7. Review each query and its result in the corresponding topic section.

You can also execute individual topic sections after the database and sample tables have been created.

## Important Safety Note

The script contains:

```sql
DROP TABLE IF EXISTS student_courses;
DROP TABLE IF EXISTS students;
```

Running the full script again drops and recreates **only** the `student_courses` and `students` tables inside `interview_practice`. Any data already stored in those two tables will be deleted. Do not run the script in a database where you need to preserve data in these tables.

## Learning Goal

This repository documents practical SQL learning across data retrieval, filtering, aggregation, joins, conditional logic, NULL handling, subqueries, CTEs, and window functions. It is intended as a practice reference and a foundation for applying SQL to larger datasets and data-analysis projects.

---

**Tools:** MySQL 8.0+ · MySQL Workbench  
**Focus:** SQL fundamentals, data querying, and analytical query techniques

## Key Learning Outcomes

By completing the examples in this repository, I practised how to:

- Retrieve relevant data and remove duplicate values with `SELECT` and `DISTINCT`.
- Filter records using `WHERE`, logical operators, ranges, lists, and pattern matching.
- Sort and limit query results.
- Summarise data using aggregate functions such as `COUNT`, `SUM`, and `AVG`.
- Group records and filter grouped results using `GROUP BY` and `HAVING`.
- Combine related tables using `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Create conditional categories using `CASE WHEN`.
- Identify and handle missing values using NULL checks and `IFNULL`.
- Write subqueries, including correlated subqueries.
- Organise queries using CTEs and analyse rows using window functions such as `ROW_NUMBER`, `RANK`, and `DENSE_RANK`.

These are practice outcomes from the examples in this repository. The sample dataset is designed for learning SQL concepts, so this project does not claim business or performance findings from real-world data.
