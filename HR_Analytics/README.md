# HR Analytics — Workforce & Attrition Analysis

An independently developed MySQL 8.0 portfolio project for analysing a fictional company's workforce. The database and sample records are synthetic and created for SQL practice; they do not represent a real employer or employee population.

## Business goals
- Understand headcount and workforce composition.
- Compare departments and job roles.
- Analyse compensation and tenure.
- Identify attrition patterns.
- Explore performance and promotion indicators.

## Stack
MySQL 8.0+, MySQL Workbench.

## Files
- `01_setup_and_data.sql` — creates the schema, tables, constraints, and synthetic sample data.
- `02_business_questions.md` — 30 practice questions, ordered from beginner to advanced.
- `03_reference_solutions.sql` — reference solutions for self-checking after attempting each question.

## Run it
1. Open MySQL Workbench and connect to your local MySQL 8.0+ server.
2. Open and execute `01_setup_and_data.sql`.
3. Confirm that the `hr_analytics` schema and its four tables were created.
4. Attempt the questions in `02_business_questions.md` before checking the solutions.

## Data model
- `departments` (one-to-many) `employees`
- `job_roles` (one-to-many) `employees`
- `employees` (one-to-many) `performance_reviews`

## Notes
All names, salaries, dates, departments, and performance records are fictional. This project is designed to demonstrate SQL querying and business reasoning, not to make claims about a real organisation.