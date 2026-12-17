DROP DATABASE IF EXISTS tuition_fee_db;
CREATE DATABASE tuition_fee_db;
USE tuition_fee_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    class VARCHAR(10) NOT NULL,
    city VARCHAR(30) NOT NULL
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    monthly_fee DECIMAL(8,2) NOT NULL
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    amount DECIMAL(8,2) NOT NULL,
    paid_on DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

SHOW TABLES;

INSERT INTO students (student_id, name, class, city) VALUES
(1, 'Aarav Mehta', '10A', 'Ahmedabad'),
(2, 'Diya Shah', '10A', 'Surat'),
(3, 'Kabir Rao', '9B', 'Vadodara'),
(4, 'Isha Patel', '9B', 'Rajkot'),
(5, 'Rohan Joshi', '10A', 'Bhavnagar');

INSERT INTO courses (course_id, course_name, monthly_fee) VALUES
(1, 'Maths', 1500),
(2, 'Science', 1800),
(3, 'English', 800);

-- October payments
INSERT INTO payments (student_id, course_id, amount, paid_on) VALUES
(1, 1, 1500, '2026-10-05'),
(2, 2, 1800, '2026-10-06'),
(3, 3, 800, '2026-10-07'),
(4, 1, 1500, '2026-10-10'),
(5, 2, 1800, '2026-10-12');

-- English fee changes from November
UPDATE courses SET monthly_fee = 900 WHERE course_id = 3;

-- November payments
INSERT INTO payments (student_id, course_id, amount, paid_on) VALUES
(1, 2, 1800, '2026-11-04'),
(2, 1, 1500, '2026-11-05'),
(3, 3, 900, '2026-11-08'),
(4, 1, 1500, '2026-11-10'),
(5, 3, 900, '2026-11-12');

DELETE FROM payments WHERE payment_id = 10;

SELECT s.name, c.course_name, p.amount, p.paid_on
FROM payments AS p
JOIN students AS s ON p.student_id = s.student_id
JOIN courses AS c ON p.course_id = c.course_id
ORDER BY p.paid_on;

DELIMITER $$
CREATE PROCEDURE monthly_fee_summary(IN p_month INT, IN p_year INT)
BEGIN
    SELECT c.course_name,
           COUNT(*) AS number_of_payments,
           SUM(p.amount) AS total_collected
    FROM payments AS p
    JOIN courses AS c ON p.course_id = c.course_id
    WHERE MONTH(p.paid_on) = p_month AND YEAR(p.paid_on) = p_year
    GROUP BY c.course_id, c.course_name;

    SELECT SUM(amount) AS grand_total
    FROM payments
    WHERE MONTH(paid_on) = p_month AND YEAR(paid_on) = p_year;
END $$
DELIMITER ;

-- Hand check of the 10 payments (payment 10 was deleted)
-- October: 1500 + 1800 + 800 + 1500 + 1800 = 7400
-- November: 1800 + 1500 + 900 + 1500 = 5700 (deleted 900 not counted)

CALL monthly_fee_summary(10, 2026);
CALL monthly_fee_summary(11, 2026);