CREATE DATABASE IF NOT EXISTS librarydb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE librarydb;

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    book_name VARCHAR(150) NOT NULL,
    due_days INT NOT NULL DEFAULT 0,
    fine DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO students (id, student_name, book_name, due_days, fine)
VALUES
    (1, 'Rahul Sharma',  'Core Java Volume I',               3,   6.00),
    (2, 'Priya Patel',   'Database Management Systems',       8,  40.00),
    (3, 'Amit Kumar',    'Operating System Concepts',         12, 120.00),
    (4, 'Sneha Singh',   'Introduction to Algorithms',        0,   0.00),
    (5, 'Vikram Rao',    'Computer Networks by Tanenbaum',    5,  10.00);

SELECT CONCAT('Setup complete! Total records: ', COUNT(*)) AS Status FROM students;
