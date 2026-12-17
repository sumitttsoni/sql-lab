USE school_db;

ALTER TABLE marks
ADD CONSTRAINT fk_marks_student
FOREIGN KEY (roll_no) REFERENCES students(roll_no);

ALTER TABLE marks
ADD CONSTRAINT fk_marks_subject
FOREIGN KEY (subject_id) REFERENCES subjects(subject_id);

-- INSERT INTO marks (roll_no, subject_id, marks_obtained) VALUES (99, 1, 50);
-- Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails (`school_db`.`marks`, CONSTRAINT `fk_marks_student` FOREIGN KEY (`roll_no`) REFERENCES `students` (`roll_no`))

INSERT INTO students (roll_no, name, class, city, email)
VALUES (1, 'Aarav Mehta', '10A', 'Ahmedabad', 'aarav@example.com');

INSERT INTO marks (roll_no, subject_id, marks_obtained)
VALUES (1,1,78), (1,2,85), (1,3,66), (1,4,72);


SELECT s.name, sub.subject_name, m.marks_obtained, sub.max_marks
FROM students AS s
INNER JOIN marks AS m ON s.roll_no = m.roll_no
INNER JOIN subjects AS sub ON m.subject_id = sub.subject_id
WHERE s.roll_no = 1
ORDER BY sub.subject_name;


INSERT INTO students (roll_no, name, class, city, email)
VALUES (9, 'Neha Desai', '9B', 'Nadiad', 'neha@example.com');


SELECT s.roll_no, s.name, s.class
FROM students AS s
LEFT JOIN marks AS m ON s.roll_no = m.roll_no
WHERE m.marks_id IS NULL;


SELECT sub.subject_name, COUNT(m.marks_id) AS marks_count
FROM marks AS m
RIGHT JOIN subjects AS sub ON m.subject_id = sub.subject_id
GROUP BY sub.subject_id, sub.subject_name;