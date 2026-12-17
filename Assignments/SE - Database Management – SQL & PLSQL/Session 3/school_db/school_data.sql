USE school_db;

INSERT INTO students (roll_no, name, class, city, email) VALUES
(1, 'Aarav Mehta', '9A', 'Ahmedabad', 'aarav@example.com'),
(2, 'Diya Shah', '9A', 'Surat', 'diya@example.com'),
(3, 'Kabir Rao', '9A', 'Vadodara', 'kabir@example.com'),
(4, 'Isha Patel', '9A', 'Rajkot', 'isha@example.com'),
(5, 'Rohan Joshi', '9B', 'Bhavnagar', 'rohan@example.com'),
(6, 'Meera Nair', '9B', 'Kochi', 'meera@example.com'),
(7, 'Arjun Verma', '9B', 'Jaipur', 'arjun@example.com'),
(8, 'Sneha Iyer', '9B', 'Pune', 'sneha@example.com');

INSERT INTO subjects (subject_id, subject_name, max_marks) VALUES
(1, 'Maths', 100),
(2, 'Science', 100),
(3, 'English', 100),
(4, 'Hindi', 100),
(5, 'Social Science', 100);

SELECT * FROM students;
SELECT * FROM subjects;
INSERT INTO marks (roll_no, subject_id, marks_obtained) VALUES
(1,1,78), (1,2,85), (1,3,66), (1,4,72),
(2,1,91), (2,2,88), (2,3,79), (2,4,83),
(3,1,45), (3,2,52), (3,3,61), (3,4,58),
(4,1,67), (4,2,73), (4,3,82), (4,4,90),
(5,1,39), (5,2,48), (5,3,55), (5,4,62);

SELECT * FROM marks;
UPDATE students SET class = '10A' WHERE class = '9A' AND roll_no > 0;
SELECT * FROM students;

UPDATE students SET city = 'Gandhinagar' WHERE roll_no = 2;
SELECT * FROM students WHERE roll_no = 2;

UPDATE marks SET marks_obtained = marks_obtained + 5 WHERE marks_id = 17;
SELECT * FROM marks WHERE marks_id = 17;
INSERT INTO marks (roll_no, subject_id, marks_obtained) VALUES (1,1,78);

DELETE FROM marks WHERE roll_no = 1 AND subject_id = 1
ORDER BY marks_id DESC LIMIT 1;

SELECT * FROM marks LIMIT 5;

DELETE FROM marks WHERE roll_no = 1 AND marks_id > 0;
DELETE FROM students WHERE roll_no = 1;

SELECT * FROM marks LIMIT 5;