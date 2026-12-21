-- HR Analytics | Reference solutions | MySQL 8.0+
USE hr_analytics;

-- 1 Employee count
SELECT COUNT(*) AS employee_count FROM employees;
-- 2 Active employees
SELECT COUNT(*) AS active_employees FROM employees WHERE employment_status='Active';
-- 3 Distinct employment statuses
SELECT DISTINCT employment_status FROM employees;
-- 4 Five highest-paid employees
SELECT employee_id,first_name,last_name,salary FROM employees ORDER BY salary DESC LIMIT 5;
-- 5 Hired after 2021-01-01
SELECT * FROM employees WHERE hire_date>'2021-01-01';
-- 6 Company average salary
SELECT ROUND(AVG(salary),2) AS average_salary FROM employees;
-- 7 Headcount by employment status
SELECT employment_status,COUNT(*) AS employee_count FROM employees GROUP BY employment_status;
-- 8 Salary range by department
SELECT d.department_name,MIN(e.salary) AS min_salary,MAX(e.salary) AS max_salary,ROUND(AVG(e.salary),2) AS avg_salary
FROM employees e JOIN departments d ON e.department_id=d.department_id GROUP BY d.department_id,d.department_name;
-- 9 Employees by department (includes empty departments)
SELECT d.department_name,COUNT(e.employee_id) AS employee_count
FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name;
-- 10 Active headcount by department
SELECT d.department_name,COUNT(CASE WHEN e.employment_status='Active' THEN 1 END) AS active_headcount
FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name;
-- 11 Average salary by job title
SELECT r.role_title,ROUND(AVG(e.salary),2) AS avg_salary
FROM employees e JOIN job_roles r ON e.role_id=r.role_id GROUP BY r.role_id,r.role_title;
-- 12 Departments with more than three employees
SELECT d.department_name,COUNT(*) AS employee_count FROM employees e
JOIN departments d ON e.department_id=d.department_id GROUP BY d.department_id,d.department_name HAVING COUNT(*)>3;
-- 13 Department share of total headcount
SELECT d.department_name,COUNT(e.employee_id) AS employee_count,
ROUND(100*COUNT(e.employee_id)/(SELECT COUNT(*) FROM employees),2) AS headcount_pct
FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name;
-- 14 Employee count by department and gender
SELECT department_id,gender,COUNT(*) AS employee_count FROM employees GROUP BY department_id,gender;
-- 15 Employee, department and role
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,d.department_name,r.role_title
FROM employees e JOIN departments d ON e.department_id=d.department_id JOIN job_roles r ON e.role_id=r.role_id;
-- 16 Employee and manager names
SELECT e.employee_id,CONCAT(e.first_name,' ',e.last_name) AS employee_name,
CONCAT(m.first_name,' ',m.last_name) AS manager_name
FROM employees e LEFT JOIN employees m ON e.manager_id=m.employee_id;
-- 17 Average tenure of employees who left
SELECT ROUND(AVG(TIMESTAMPDIFF(DAY,hire_date,termination_date))/365.25,2) AS avg_years_before_exit
FROM employees WHERE termination_date IS NOT NULL;
-- 18 Recorded exit share by department (not an annualised attrition rate)
SELECT d.department_name,SUM(e.employment_status IN ('Resigned','Terminated')) AS exits,COUNT(*) AS employee_records,
ROUND(100*SUM(e.employment_status IN ('Resigned','Terminated'))/COUNT(*),2) AS recorded_exit_pct
FROM employees e JOIN departments d ON e.department_id=d.department_id GROUP BY d.department_id,d.department_name;
-- 19 Employees earning above company average
SELECT * FROM employees WHERE salary>(SELECT AVG(salary) FROM employees);
-- 20 Highest-paid employee(s) in each department
WITH ranked AS (SELECT e.*,DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS salary_rank FROM employees e)
SELECT employee_id,first_name,last_name,department_id,salary FROM ranked WHERE salary_rank=1;
-- 21 Salary ranking within department
SELECT employee_id,first_name,last_name,department_id,salary,
RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS salary_rank FROM employees;
-- 22 Second-highest distinct salary in each department
WITH ranked AS (SELECT e.*,DENSE_RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) AS salary_rank FROM employees e)
SELECT employee_id,first_name,last_name,department_id,salary FROM ranked WHERE salary_rank=2;
-- 23 Departments with average salary above company average
SELECT d.department_name,AVG(e.salary) AS department_avg
FROM employees e JOIN departments d ON e.department_id=d.department_id
GROUP BY d.department_id,d.department_name HAVING AVG(e.salary)>(SELECT AVG(salary) FROM employees);
-- 24 Average latest review rating by department
WITH latest AS (SELECT pr.*,ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY review_date DESC,review_id DESC) AS rn FROM performance_reviews pr)
SELECT d.department_name,ROUND(AVG(l.rating),2) AS avg_latest_rating
FROM latest l JOIN employees e ON l.employee_id=e.employee_id JOIN departments d ON e.department_id=d.department_id
WHERE l.rn=1 GROUP BY d.department_id,d.department_name;
-- 25 Employees whose latest rating is at least 4
WITH latest AS (SELECT pr.*,ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY review_date DESC,review_id DESC) AS rn FROM performance_reviews pr)
SELECT e.employee_id,e.first_name,e.last_name,l.rating FROM latest l JOIN employees e ON l.employee_id=e.employee_id
WHERE l.rn=1 AND l.rating>=4.0;
-- 26 Average rating across all reviews by department
SELECT d.department_name,ROUND(AVG(pr.rating),2) AS avg_rating
FROM performance_reviews pr JOIN employees e ON pr.employee_id=e.employee_id JOIN departments d ON e.department_id=d.department_id
GROUP BY d.department_id,d.department_name;
-- 27 Employees recommended for promotion in their latest review
WITH latest AS (SELECT pr.*,ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY review_date DESC,review_id DESC) AS rn FROM performance_reviews pr)
SELECT e.employee_id,e.first_name,e.last_name,l.rating FROM latest l JOIN employees e ON l.employee_id=e.employee_id
WHERE l.rn=1 AND l.promotion_recommended=1;
-- 28 Difference between employee salary and department average
SELECT e.employee_id,e.first_name,e.last_name,e.salary,
ROUND(e.salary-AVG(e.salary) OVER(PARTITION BY department_id),2) AS difference_from_department_avg FROM employees e;
-- 29 Top two review records by goal completion in each department
WITH ranked AS (
 SELECT e.employee_id,e.first_name,e.last_name,e.department_id,pr.goal_completion_pct,
 ROW_NUMBER() OVER(PARTITION BY e.department_id ORDER BY pr.goal_completion_pct DESC,pr.review_date DESC,pr.review_id DESC) AS rn
 FROM employees e JOIN performance_reviews pr ON e.employee_id=pr.employee_id
)
SELECT * FROM ranked WHERE rn<=2;
-- 30 Department summary
SELECT d.department_name,COUNT(e.employee_id) AS headcount,
SUM(e.employment_status='Active') AS active_headcount,ROUND(AVG(e.salary),2) AS avg_salary,
SUM(e.employment_status IN ('Resigned','Terminated')) AS recorded_exits
FROM departments d LEFT JOIN employees e ON d.department_id=e.department_id GROUP BY d.department_id,d.department_name;
