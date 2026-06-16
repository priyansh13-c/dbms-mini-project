USE quiz_system;

-- 1. Insert 3 Sample Users
INSERT INTO users (user_id, name, email, password) VALUES 
(1, 'Alice Smith', 'alice@example.com', 'password123'),
(2, 'Bob Johnson', 'bob@example.com', 'password123'),
(3, 'Charlie Brown', 'charlie@example.com', 'password123');

-- 2. Insert Quizzes (Assumes Admin with admin_id=1 already exists)
INSERT INTO quizzes (quiz_id, title, description, created_by) VALUES
(1, 'DBMS Basics', 'Test your knowledge on Database Management Systems.', 1),
(2, 'Java Programming', 'Core Java concepts and object-oriented programming.', 1),
(3, 'Computer Networks', 'Questions about networking protocols and models.', 1),
(4, 'Operating Systems', 'Fundamentals of OS, memory management, and scheduling.', 1),
(5, 'Data Structures & Algorithms', 'Basic DSA questions including arrays, trees, and graphs.', 1);

-- 3. Insert Questions (5 per quiz)
-- Quiz 1: DBMS Basics
INSERT INTO questions (question_id, quiz_id, question_text) VALUES
(1, 1, 'What does SQL stand for?'),
(2, 1, 'Which of the following is a DDL command?'),
(3, 1, 'What is a primary key?'),
(4, 1, 'Which normal form deals with partial dependency?'),
(5, 1, 'What does ACID stand for in databases?');

-- Quiz 2: Java Programming
INSERT INTO questions (question_id, quiz_id, question_text) VALUES
(6, 2, 'What is the size of an int variable in Java?'),
(7, 2, 'Which keyword is used to inherit a class in Java?'),
(8, 2, 'Is Java a purely object-oriented programming language?'),
(9, 2, 'Which exception is thrown when an array is accessed out of bounds?'),
(10, 2, 'Which of these cannot be used for a variable name in Java?');

-- Quiz 3: Computer Networks
INSERT INTO questions (question_id, quiz_id, question_text) VALUES
(11, 3, 'How many layers are in the OSI model?'),
(12, 3, 'Which protocol is used for sending emails?'),
(13, 3, 'What does IP stand for?'),
(14, 3, 'Which of these is a MAC address?'),
(15, 3, 'Which layer is responsible for routing?');

-- Quiz 4: Operating Systems
INSERT INTO questions (question_id, quiz_id, question_text) VALUES
(16, 4, 'What is the core of the operating system called?'),
(17, 4, 'Which algorithm is used for page replacement?'),
(18, 4, 'What is a thread?'),
(19, 4, 'What does GUI stand for?'),
(20, 4, 'Which is not a state of a process?');

-- Quiz 5: Data Structures & Algorithms
INSERT INTO questions (question_id, quiz_id, question_text) VALUES
(21, 5, 'What is the time complexity of binary search?'),
(22, 5, 'Which data structure follows LIFO?'),
(23, 5, 'Which traversal of a BST gives sorted order?'),
(24, 5, 'What is the maximum number of children in a binary tree node?'),
(25, 5, 'Which sort algorithm uses divide and conquer?');

-- 4. Insert Options (4 per question, 1 correct)
-- Q1
INSERT INTO options (question_id, option_text, is_correct) VALUES
(1, 'Structured Query Language', TRUE),
(1, 'Standard Query Language', FALSE),
(1, 'Simple Query Language', FALSE),
(1, 'Sequential Query Language', FALSE);
-- Q2
INSERT INTO options (question_id, option_text, is_correct) VALUES
(2, 'SELECT', FALSE),
(2, 'INSERT', FALSE),
(2, 'CREATE', TRUE),
(2, 'UPDATE', FALSE);
-- Q3
INSERT INTO options (question_id, option_text, is_correct) VALUES
(3, 'A key that is not unique', FALSE),
(3, 'A unique identifier for a record', TRUE),
(3, 'A key used to sort data', FALSE),
(3, 'A key from another table', FALSE);
-- Q4
INSERT INTO options (question_id, option_text, is_correct) VALUES
(4, 'First Normal Form (1NF)', FALSE),
(4, 'Second Normal Form (2NF)', TRUE),
(4, 'Third Normal Form (3NF)', FALSE),
(4, 'BCNF', FALSE);
-- Q5
INSERT INTO options (question_id, option_text, is_correct) VALUES
(5, 'Atomicity, Consistency, Isolation, Durability', TRUE),
(5, 'Accuracy, Consistency, Isolation, Durability', FALSE),
(5, 'Atomicity, Control, Isolation, Durability', FALSE),
(5, 'Atomicity, Consistency, Integrity, Data', FALSE);

-- Q6
INSERT INTO options (question_id, option_text, is_correct) VALUES
(6, '8 bits', FALSE),
(6, '16 bits', FALSE),
(6, '32 bits', TRUE),
(6, '64 bits', FALSE);
-- Q7
INSERT INTO options (question_id, option_text, is_correct) VALUES
(7, 'extends', TRUE),
(7, 'implements', FALSE),
(7, 'inherits', FALSE),
(7, 'super', FALSE);
-- Q8
INSERT INTO options (question_id, option_text, is_correct) VALUES
(8, 'Yes, absolutely', FALSE),
(8, 'No, because it uses primitive data types', TRUE),
(8, 'No, because of pointers', FALSE),
(8, 'Yes, because everything is an object', FALSE);
-- Q9
INSERT INTO options (question_id, option_text, is_correct) VALUES
(9, 'NullPointerException', FALSE),
(9, 'ArrayIndexOutOfBoundsException', TRUE),
(9, 'ArithmeticException', FALSE),
(9, 'IndexNotFoundException', FALSE);
-- Q10
INSERT INTO options (question_id, option_text, is_correct) VALUES
(10, 'identifier', FALSE),
(10, 'keyword', TRUE),
(10, 'class', FALSE),
(10, 'string', FALSE);

-- Q11
INSERT INTO options (question_id, option_text, is_correct) VALUES
(11, '5', FALSE),
(11, '6', FALSE),
(11, '7', TRUE),
(11, '8', FALSE);
-- Q12
INSERT INTO options (question_id, option_text, is_correct) VALUES
(12, 'HTTP', FALSE),
(12, 'FTP', FALSE),
(12, 'SMTP', TRUE),
(12, 'SNMP', FALSE);
-- Q13
INSERT INTO options (question_id, option_text, is_correct) VALUES
(13, 'Internet Protocol', TRUE),
(13, 'Intranet Protocol', FALSE),
(13, 'Internal Protocol', FALSE),
(13, 'Internet Path', FALSE);
-- Q14
INSERT INTO options (question_id, option_text, is_correct) VALUES
(14, '192.168.1.1', FALSE),
(14, '00:1A:2B:3C:4D:5E', TRUE),
(14, '127.0.0.1', FALSE),
(14, 'FE80::1', FALSE);
-- Q15
INSERT INTO options (question_id, option_text, is_correct) VALUES
(15, 'Data Link Layer', FALSE),
(15, 'Network Layer', TRUE),
(15, 'Transport Layer', FALSE),
(15, 'Application Layer', FALSE);

-- Q16
INSERT INTO options (question_id, option_text, is_correct) VALUES
(16, 'Shell', FALSE),
(16, 'Kernel', TRUE),
(16, 'Hardware', FALSE),
(16, 'Compiler', FALSE);
-- Q17
INSERT INTO options (question_id, option_text, is_correct) VALUES
(17, 'LRU', TRUE),
(17, 'Round Robin', FALSE),
(17, 'SJF', FALSE),
(17, 'FCFS', FALSE);
-- Q18
INSERT INTO options (question_id, option_text, is_correct) VALUES
(18, 'A heavy weight process', FALSE),
(18, 'A lightweight process', TRUE),
(18, 'A piece of hardware', FALSE),
(18, 'A memory segment', FALSE);
-- Q19
INSERT INTO options (question_id, option_text, is_correct) VALUES
(19, 'Graphical User Interface', TRUE),
(19, 'General User Interface', FALSE),
(19, 'Global User Interface', FALSE),
(19, 'Graphic Usage Interaction', FALSE);
-- Q20
INSERT INTO options (question_id, option_text, is_correct) VALUES
(20, 'Ready', FALSE),
(20, 'Running', FALSE),
(20, 'Waiting', FALSE),
(20, 'Sleeping', TRUE);

-- Q21
INSERT INTO options (question_id, option_text, is_correct) VALUES
(21, 'O(1)', FALSE),
(21, 'O(n)', FALSE),
(21, 'O(log n)', TRUE),
(21, 'O(n^2)', FALSE);
-- Q22
INSERT INTO options (question_id, option_text, is_correct) VALUES
(22, 'Queue', FALSE),
(22, 'Stack', TRUE),
(22, 'Tree', FALSE),
(22, 'Graph', FALSE);
-- Q23
INSERT INTO options (question_id, option_text, is_correct) VALUES
(23, 'Pre-order', FALSE),
(23, 'In-order', TRUE),
(23, 'Post-order', FALSE),
(23, 'Level-order', FALSE);
-- Q24
INSERT INTO options (question_id, option_text, is_correct) VALUES
(24, '1', FALSE),
(24, '2', TRUE),
(24, '3', FALSE),
(24, 'Any number', FALSE);
-- Q25
INSERT INTO options (question_id, option_text, is_correct) VALUES
(25, 'Bubble Sort', FALSE),
(25, 'Insertion Sort', FALSE),
(25, 'Merge Sort', TRUE),
(25, 'Selection Sort', FALSE);

-- 5. Insert Quiz Attempts (5 sample attempts)
INSERT INTO quiz_attempts (attempt_id, user_id, quiz_id, score) VALUES
(1, 1, 1, 4),
(2, 1, 2, 3),
(3, 2, 3, 5),
(4, 3, 1, 2),
(5, 3, 4, 4);

-- 6. Verification Queries (As requested)
/*
SELECT * FROM users;
SELECT * FROM quizzes;
SELECT * FROM questions;
SELECT * FROM options;
SELECT * FROM quiz_attempts;

SELECT u.name, q.title, qa.score 
FROM quiz_attempts qa 
JOIN users u ON qa.user_id = u.user_id 
JOIN quizzes q ON qa.quiz_id = q.quiz_id;

SELECT q.title, COUNT(qa.attempt_id) AS total_attempts 
FROM quizzes q 
LEFT JOIN quiz_attempts qa ON q.quiz_id = qa.quiz_id 
GROUP BY q.quiz_id;
*/
