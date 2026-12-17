USE school_db;

-- 1. Class 10A students sorted by name
SELECT roll_no, name AS student_name, class
FROM students
WHERE class = '10A'
ORDER BY name;

-- 2. Marks of 80 or more, highest first
SELECT roll_no, subject_id, marks_obtained AS marks
FROM marks
WHERE marks_obtained >= 80
ORDER BY marks_obtained DESC;

-- 3. Three highest marks
SELECT roll_no, subject_id, marks_obtained AS top_marks
FROM marks
ORDER BY marks_obtained DESC
LIMIT 3;

-- 4. All student names
SELECT name AS student_name
FROM students;
-- 5. Total marks of roll number 1
SELECT SUM(marks_obtained) AS total_marks_roll_1
FROM marks
WHERE roll_no = 1;

-- 6. Average marks of subject 1
SELECT ROUND(AVG(marks_obtained), 2) AS average_maths_marks
FROM marks
WHERE subject_id = 1;

-- 7. Number of students in class 10A
SELECT COUNT(*) AS students_in_10A
FROM students
WHERE class = '10A';
-- 8. Average marks per subject
SELECT subject_id, ROUND(AVG(marks_obtained), 2) AS average_marks
FROM marks
GROUP BY subject_id;

-- 9. Total marks per roll number, highest first
SELECT roll_no, SUM(marks_obtained) AS total_marks
FROM marks
GROUP BY roll_no
ORDER BY total_marks DESC;

-- 10. Number of marks rows per subject
SELECT subject_id, COUNT(*) AS marks_rows
FROM marks
GROUP BY subject_id;
-- 11. Topper
SELECT roll_no, SUM(marks_obtained) AS total
FROM marks
GROUP BY roll_no
ORDER BY total DESC
LIMIT 1;