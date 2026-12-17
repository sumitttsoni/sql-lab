DROP DATABASE IF EXISTS school_db;
CREATE DATABASE IF NOT EXISTS school_db;
USE school_db;

CREATE TABLE IF NOT EXISTS students (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    class VARCHAR(10),
    city VARCHAR(30)
);

DESCRIBE students;
CREATE TABLE IF NOT EXISTS subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(40) NOT NULL,
    max_marks INT
);

CREATE TABLE IF NOT EXISTS marks (
    marks_id INT PRIMARY KEY AUTO_INCREMENT,
    roll_no INT,
    subject_id INT,
    marks_obtained INT
);

ALTER TABLE students ADD COLUMN email VARCHAR(60);
DESCRIBE students;
ALTER TABLE students MODIFY COLUMN city VARCHAR(50);
DESCRIBE students;
CREATE TABLE temp_notes (
    note_id INT,
    note VARCHAR(100)
);
DROP TABLE temp_notes;
SHOW TABLES;