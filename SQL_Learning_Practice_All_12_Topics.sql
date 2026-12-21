/*
===============================================================================
SQL LEARNING PRACTICE - ALL 12 TOPICS
Database: MySQL 8.0+
Tool: MySQL Workbench

This is a single, standalone practice script. It creates the sample database
and tables, inserts the sample data used during the lessons, and includes the
SQL examples and exercises covered across all 12 topics.

IMPORTANT:
- Running this script drops and recreates ONLY the two practice tables below:
  students and student_courses, inside interview_practice.
- Do not run it in a database containing data you need to keep.
- The student_courses table intentionally includes student_id = 9, which has
  no matching student, to demonstrate RIGHT JOIN and unmatched records.
- Requires MySQL 8.0+ for CTEs and window functions.
===============================================================================
*/

-- =============================================================================
-- 0. CREATE DATABASE AND SAMPLE DATASET
-- =============================================================================

CREATE DATABASE IF NOT EXISTS interview_practice;
USE interview_practice;

-- Drop in dependency order so this script can be run again from the beginning.
DROP TABLE IF EXISTS student_courses;
DROP TABLE IF EXISTS students;

-- Create the students table.
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    age INT,
    marks INT
);

-- Insert the 8 students used throughout the lessons.
INSERT INTO students (id, name, city, age, marks) VALUES
(1, 'Amit',  'Pune',   25, 85),
(2, 'Priya', 'Mumbai', 23, 90),
(3, 'Rahul', 'Nagpur', 26, 75),
(4, 'Sneha', 'Pune',   22, 88),
(5, 'Karan', 'Mumbai', 24, 65),
(6, 'Neha',  'Nagpur', 23, 95),
(7, 'Vikas', 'Pune',   27, 70),
(8, 'Pooja', 'Mumbai', 21, 82);

-- Create the student_courses table.
-- student_id = 9 is intentionally unmatched to demonstrate RIGHT JOIN.
CREATE TABLE student_courses (
    student_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

INSERT INTO student_courses (student_id, course_name) VALUES
(1, 'Python'),
(2, 'SQL'),
(3, 'Power BI'),
(4, 'Excel'),
(5, 'Python'),
(6, 'SQL'),
(7, 'Statistics'),
(9, 'Data Analytics');

-- Check that the sample data was created successfully.
SELECT * FROM students;
SELECT * FROM student_courses;


-- =============================================================================
-- TOPIC 1: SELECT, FROM, DISTINCT
-- =============================================================================

-- 1. Display all columns and rows.
SELECT *
FROM students;

-- 2. Display only student names and marks.
SELECT name, marks
FROM students;

-- 3. Display student ID, name and city.
SELECT id, name, city
FROM students;

-- 4. Display unique cities.
SELECT DISTINCT city
FROM students;


-- =============================================================================
-- TOPIC 2: WHERE
-- =============================================================================

-- 1. Find students who scored more than 80 marks.
SELECT *
FROM students
WHERE marks > 80;

-- 2. Find students who belong to Mumbai.
SELECT *
FROM students
WHERE city = 'Mumbai';

-- 3. Find students who scored less than 75 marks.
SELECT *
FROM students
WHERE marks < 75;

-- 4. Find students who are at least 24 years old.
SELECT *
FROM students
WHERE age >= 24;


-- =============================================================================
-- TOPIC 3: AND, OR, NOT
-- =============================================================================

-- 1. Students from Pune whose marks are greater than 80.
SELECT *
FROM students
WHERE city = 'Pune'
  AND marks > 80;

-- 2. Students from either Mumbai or Nagpur.
SELECT *
FROM students
WHERE city = 'Mumbai'
   OR city = 'Nagpur';

-- 3. Students who do not belong to Pune.
SELECT *
FROM students
WHERE NOT city = 'Pune';


-- =============================================================================
-- TOPIC 4: IN, BETWEEN, LIKE
-- =============================================================================

-- 1. Students from Pune or Nagpur.
SELECT *
FROM students
WHERE city IN ('Pune', 'Nagpur');

-- 2. Students whose marks are between 75 and 90, including both endpoints.
SELECT *
FROM students
WHERE marks BETWEEN 75 AND 90;

-- 3. Names beginning with P.
SELECT *
FROM students
WHERE name LIKE 'P%';

-- 4. Names ending with a.
SELECT *
FROM students
WHERE name LIKE '%a';

-- 5. Names containing ha.
SELECT *
FROM students
WHERE name LIKE '%ha%';


-- =============================================================================
-- TOPIC 5: ORDER BY, LIMIT
-- =============================================================================

-- 1. Sort students by age from highest to lowest.
SELECT *
FROM students
ORDER BY age DESC;

-- 2. Sort students by marks from lowest to highest.
SELECT *
FROM students
ORDER BY marks ASC;

-- 3. Find the top 3 students by marks.
SELECT *
FROM students
ORDER BY marks DESC
LIMIT 3;


-- =============================================================================
-- TOPIC 6: AGGREGATE FUNCTIONS
-- =============================================================================

-- 1. Count all student rows.
SELECT COUNT(*) AS total_students
FROM students;

-- 2. Calculate total marks.
SELECT SUM(marks) AS total_marks
FROM students;

-- 3. Calculate average marks.
SELECT AVG(marks) AS average_marks
FROM students;

-- 4. Find the lowest marks.
SELECT MIN(marks) AS lowest_marks
FROM students;

-- 5. Find the highest marks.
SELECT MAX(marks) AS highest_marks
FROM students;

-- 6. Show count, sum, average, minimum and maximum together.
SELECT
    COUNT(*) AS total_students,
    SUM(marks) AS total_marks,
    AVG(marks) AS average_marks,
    MIN(marks) AS lowest_marks,
    MAX(marks) AS highest_marks
FROM students;


-- =============================================================================
-- TOPIC 7: GROUP BY, HAVING
-- =============================================================================

-- 1. Count students in each city.
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city;

-- 2. Calculate average marks for each city.
SELECT city, AVG(marks) AS average_marks
FROM students
GROUP BY city;

-- 3. Show only cities whose average marks are greater than 80.
SELECT city, AVG(marks) AS average_marks
FROM students
GROUP BY city
HAVING AVG(marks) > 80;

-- 4. Show cities with more than 2 students.
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
HAVING COUNT(*) > 2;

-- 5. First filter students by age, then group by city and filter groups.
SELECT city, COUNT(*) AS student_count
FROM students
WHERE age > 24
GROUP BY city
HAVING COUNT(*) >= 2;

-- 6. Find cities with at least 2 students whose marks are greater than 75.
SELECT city, COUNT(*) AS student_count
FROM students
WHERE marks > 75
GROUP BY city
HAVING COUNT(*) >= 2;


-- =============================================================================
-- TOPIC 8: JOINS
-- =============================================================================

-- INNER JOIN: only rows with matching student IDs in both tables.
SELECT
    students.name,
    students.city,
    student_courses.course_name
FROM students
INNER JOIN student_courses
    ON students.id = student_courses.student_id;

-- INNER JOIN with a course filter: students enrolled in Python.
SELECT
    students.name,
    students.city,
    student_courses.course_name
FROM students
INNER JOIN student_courses
    ON students.id = student_courses.student_id
WHERE student_courses.course_name = 'Python';

-- INNER JOIN with a city filter: students from Pune and their courses.
SELECT
    students.name,
    students.city,
    student_courses.course_name
FROM students
INNER JOIN student_courses
    ON students.id = student_courses.student_id
WHERE students.city = 'Pune';

-- INNER JOIN: students enrolled in SQL.
SELECT
    students.name,
    student_courses.course_name
FROM students
INNER JOIN student_courses
    ON students.id = student_courses.student_id
WHERE student_courses.course_name = 'SQL';

-- INNER JOIN: students who scored more than 85, with their course.
SELECT
    students.name,
    students.marks,
    student_courses.course_name
FROM students
INNER JOIN student_courses
    ON students.id = student_courses.student_id
WHERE students.marks > 85;

-- LEFT JOIN: keep all students, even if no course is assigned.
SELECT
    students.name,
    student_courses.course_name
FROM students
LEFT JOIN student_courses
    ON students.id = student_courses.student_id;

-- LEFT JOIN: all Mumbai students and any course they have.
SELECT
    students.name,
    students.city,
    student_courses.course_name
FROM students
LEFT JOIN student_courses
    ON students.id = student_courses.student_id
WHERE students.city = 'Mumbai';

-- RIGHT JOIN: keep all course rows, including unmatched student_id = 9.
SELECT
    students.name,
    student_courses.course_name
FROM students
RIGHT JOIN student_courses
    ON students.id = student_courses.student_id;

-- RIGHT JOIN with IN: SQL and Data Analytics course records.
SELECT
    students.name,
    student_courses.course_name
FROM students
RIGHT JOIN student_courses
    ON students.id = student_courses.student_id
WHERE student_courses.course_name IN ('SQL', 'Data Analytics');


-- =============================================================================
-- TOPIC 9: CASE WHEN
-- =============================================================================

-- 1. Classify performance using marks.
SELECT
    name,
    marks,
    CASE
        WHEN marks >= 90 THEN 'Excellent'
        WHEN marks >= 75 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance
FROM students;

-- 2. Classify students as Pass or Fail.
SELECT
    name,
    marks,
    CASE
        WHEN marks >= 75 THEN 'Pass'
        ELSE 'Fail'
    END AS result
FROM students;

-- 3. Classify students by age.
SELECT
    name,
    age,
    CASE
        WHEN age > 25 THEN 'Senior'
        WHEN age <= 22 THEN 'Young'
        ELSE 'Adult'
    END AS age_category
FROM students;

-- 4. Classify cities into zones.
SELECT
    name,
    city,
    CASE
        WHEN city = 'Pune' THEN 'West Zone'
        WHEN city = 'Mumbai' THEN 'West Zone'
        WHEN city = 'Nagpur' THEN 'Central Zone'
        ELSE 'Other Zone'
    END AS city_zone
FROM students;

-- 5. Assign grades by mark ranges.
SELECT
    name,
    marks,
    CASE
        WHEN marks >= 90 THEN 'A Grade'
        WHEN marks BETWEEN 80 AND 89 THEN 'B Grade'
        WHEN marks BETWEEN 70 AND 79 THEN 'C Grade'
        ELSE 'D Grade'
    END AS grade
FROM students;


-- =============================================================================
-- TOPIC 10: NULL HANDLING
-- =============================================================================

-- 1. Find students without a matching course.
SELECT
    students.name,
    student_courses.course_name
FROM students
LEFT JOIN student_courses
    ON students.id = student_courses.student_id
WHERE student_courses.course_name IS NULL;

-- 2. Find students with a non-NULL course.
SELECT
    students.name,
    student_courses.course_name
FROM students
LEFT JOIN student_courses
    ON students.id = student_courses.student_id
WHERE student_courses.course_name IS NOT NULL;

-- 3. Replace NULL course names with a readable label.
SELECT
    students.name,
    IFNULL(student_courses.course_name, 'Not Enrolled') AS course
FROM students
LEFT JOIN student_courses
    ON students.id = student_courses.student_id;

-- 4. Compare all joined rows with the number of non-NULL course names.
SELECT
    COUNT(*) AS total_students,
    COUNT(student_courses.course_name) AS enrolled_students
FROM students
LEFT JOIN student_courses
    ON students.id = student_courses.student_id;


-- =============================================================================
-- TOPIC 11: SUBQUERIES
-- =============================================================================

-- 1. Students scoring above the overall average marks.
SELECT name, marks
FROM students
WHERE marks > (
    SELECT AVG(marks)
    FROM students
);

-- 2. Student or students with the highest marks.
SELECT name, marks
FROM students
WHERE marks = (
    SELECT MAX(marks)
    FROM students
);

-- 3. Students enrolled in SQL.
SELECT name
FROM students
WHERE id IN (
    SELECT student_id
    FROM student_courses
    WHERE course_name = 'SQL'
);

-- 4. Students enrolled in Python or Power BI.
SELECT name
FROM students
WHERE id IN (
    SELECT student_id
    FROM student_courses
    WHERE course_name IN ('Python', 'Power BI')
);

-- 5. Students whose age is greater than the average age.
SELECT name, age
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);

-- 6. Correlated subquery: students scoring above their own city's average.
SELECT name, city, marks
FROM students
WHERE marks > (
    SELECT AVG(other_students.marks)
    FROM students AS other_students
    WHERE other_students.city = students.city
);

-- 7. Students enrolled in SQL or Statistics.
SELECT name, city
FROM students
WHERE id IN (
    SELECT student_id
    FROM student_courses
    WHERE course_name IN ('SQL', 'Statistics')
);


-- =============================================================================
-- TOPIC 12: CTEs AND WINDOW FUNCTIONS
-- =============================================================================

-- ------------------------------
-- A. COMMON TABLE EXPRESSIONS
-- ------------------------------

-- 1. CTE: count students in each city.
WITH city_counts AS (
    SELECT city, COUNT(*) AS total_students
    FROM students
    GROUP BY city
)
SELECT *
FROM city_counts;

-- 2. CTE: cities with at least 3 students.
WITH city_counts AS (
    SELECT city, COUNT(*) AS total_students
    FROM students
    GROUP BY city
)
SELECT *
FROM city_counts
WHERE total_students >= 3;

-- 3. CTE: cities with average marks greater than 80.
WITH city_average AS (
    SELECT city, AVG(marks) AS average_marks
    FROM students
    GROUP BY city
)
SELECT *
FROM city_average
WHERE average_marks > 80;

-- 4. CTE: students who scored 80 or more.
WITH high_scorers AS (
    SELECT name, marks
    FROM students
    WHERE marks >= 80
)
SELECT name, marks
FROM high_scorers;

-- 5. CTE with JOIN: students enrolled in SQL.
WITH sql_students AS (
    SELECT students.name, students.city
    FROM students
    INNER JOIN student_courses
        ON students.id = student_courses.student_id
    WHERE student_courses.course_name = 'SQL'
)
SELECT name, city
FROM sql_students;

-- ------------------------------
-- B. ROW_NUMBER()
-- ------------------------------

-- 6. Assign a unique row number by marks, highest first.
SELECT
    name,
    marks,
    ROW_NUMBER() OVER (ORDER BY marks DESC) AS position
FROM students;

-- 7. Top 3 students overall using a CTE and ROW_NUMBER().
WITH top_students AS (
    SELECT
        name,
        marks,
        ROW_NUMBER() OVER (ORDER BY marks DESC) AS position
    FROM students
)
SELECT name, marks, position
FROM top_students
WHERE position <= 3;

-- 8. Top 2 students in each city using PARTITION BY.
WITH ranked_students AS (
    SELECT
        name,
        city,
        marks,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY marks DESC
        ) AS position
    FROM students
)
SELECT name, city, marks, position
FROM ranked_students
WHERE position <= 2;

-- ------------------------------
-- C. RANK() AND DENSE_RANK()
-- ------------------------------

-- 9. Rank students by marks. The current sample has no tied marks.
SELECT
    name,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS student_rank
FROM students;

-- 10. Dense-rank students by marks.
SELECT
    name,
    marks,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS student_dense_rank
FROM students;

-- 11. Demonstrate how RANK() and DENSE_RANK() handle ties.
-- This CTE exists only for this statement and does not create a table.
WITH sample_scores AS (
    SELECT 'Neha' AS name, 95 AS marks
    UNION ALL SELECT 'Priya', 90
    UNION ALL SELECT 'Rahul', 90
    UNION ALL SELECT 'Amit', 85
)
SELECT
    name,
    marks,
    RANK() OVER (ORDER BY marks DESC) AS normal_rank,
    DENSE_RANK() OVER (ORDER BY marks DESC) AS dense_rank
FROM sample_scores;

-- ------------------------------
-- D. AGGREGATE WINDOW FUNCTIONS
-- ------------------------------

-- 12. Display every student with the overall total marks.
SELECT
    name,
    marks,
    SUM(marks) OVER () AS total_marks
FROM students;

-- 13. Display every student with the overall average marks.
SELECT
    name,
    marks,
    AVG(marks) OVER () AS average_marks
FROM students;

-- 14. Display every student with the average marks of their city.
SELECT
    name,
    city,
    marks,
    AVG(marks) OVER (PARTITION BY city) AS city_average
FROM students;


-- =============================================================================
-- END OF SQL LEARNING PRACTICE
-- =============================================================================
