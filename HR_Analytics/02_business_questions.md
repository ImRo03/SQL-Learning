# HR Analytics — 30 Business Questions

Use MySQL 8.0+. Attempt each question before opening the reference solutions. Use the fictional dataset created by `01_setup_and_data.sql`.

## Beginner: filtering, sorting and aggregation
1. How many employees are in the employee table?
2. How many employees are currently Active?
3. List all distinct employment statuses.
4. Display the five highest-paid employees.
5. Find employees hired after 1 January 2021.
6. Calculate the average salary across all employees.
7. Count employees in each employment status.
8. Find the minimum, maximum and average salary by department.

## Intermediate: GROUP BY, CASE and JOIN
9. Show employee count by department, including the department name.
10. Calculate active employee headcount by department.
11. Show average salary by job title.
12. Find departments with more than three employees.
13. Calculate each department's share of total employee headcount.
14. Count employees by gender and department.
15. Show each employee with their department and job title.
16. List employees and their manager names.
17. Calculate average tenure in years for employees who have left.
18. Calculate attrition count and attrition rate by department. Define the denominator clearly.

## Advanced: subqueries, CTEs and window functions
19. Find employees earning more than the company-wide average salary.
20. Find the highest-paid employee in each department.
21. Rank employees by salary within their department.
22. Find the second-highest salary in each department.
23. Identify departments whose average salary is above the company average.
24. For each department, calculate the average latest performance rating.
25. Find employees whose latest performance rating is at least 4.0.
26. Calculate average performance rating by department.
27. Find employees recommended for promotion in their latest review.
28. Calculate the salary difference between each employee and their department average.
29. Find the top two employees by goal completion percentage in each department.
30. Build a department summary with headcount, active headcount, average salary, and attrition count.

## Interview follow-ups
- Why should attrition rate use a clearly defined denominator?
- What is the difference between COUNT(*) and COUNT(column)?
- When can a JOIN create duplicate rows?
- Why use ROW_NUMBER() to select the latest review?
- How would you handle employees with no performance review?
