-- ================================================================
-- database_setup.sql
-- Library Fine Calculator – MySQL Database Setup Script
--
-- Purpose:
--   Run this file ONCE in MySQL Workbench or the MySQL command
--   line to create the database and table used by the application.
--
-- How to run:
--   Option A – MySQL command line:
--     mysql -u root -p < database_setup.sql
--
--   Option B – MySQL Workbench:
--     1. Open MySQL Workbench
--     2. Connect to your local MySQL server
--     3. File → Open SQL Script → select this file
--     4. Click the lightning-bolt "Execute" button
--
--   Option C – Paste directly into MySQL Workbench query editor
--
-- After running, verify with:
--   SHOW DATABASES;
--   USE librarydb;
--   DESCRIBE students;
-- ================================================================


-- ── Step 1: Create the database ─────────────────────────────
-- IF NOT EXISTS prevents an error if you run this script twice.
CREATE DATABASE IF NOT EXISTS librarydb
    CHARACTER SET utf8mb4          -- supports all Unicode characters (emojis too)
    COLLATE utf8mb4_unicode_ci;    -- case-insensitive comparison

-- Switch to our new database for all following commands
USE librarydb;


-- ── Step 2: Create the students table ───────────────────────
-- This table stores every fine record created by the application.
CREATE TABLE IF NOT EXISTS students (

    -- Primary key: auto-incremented integer.
    -- MySQL assigns id = 1, 2, 3, ... automatically on each INSERT.
    id INT AUTO_INCREMENT PRIMARY KEY,

    -- Student's full name. VARCHAR(100) = up to 100 characters.
    -- NOT NULL means this column cannot be empty/null.
    student_name VARCHAR(100) NOT NULL,

    -- Book title. VARCHAR(150) allows longer titles.
    book_name VARCHAR(150) NOT NULL,

    -- How many days the book was returned late.
    -- INT = whole number. DEFAULT 0 means "no days if not provided".
    due_days INT NOT NULL DEFAULT 0,

    -- Calculated fine in Rupees.
    -- DECIMAL(10, 2) stores numbers like 50.00, 1000.00
    --   10 = total digits
    --    2 = digits after the decimal point
    -- This avoids floating-point rounding problems (e.g., 49.99999...)
    fine DECIMAL(10, 2) NOT NULL DEFAULT 0.00,

    -- Timestamp of when this record was inserted.
    -- DEFAULT CURRENT_TIMESTAMP fills this automatically on INSERT.
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='Stores student library fine records';


-- ── Step 3: Add an index on student_name ────────────────────
-- Indexes speed up WHERE/ORDER BY queries on that column.
-- Useful if you later add a search feature.
DROP PROCEDURE IF EXISTS create_index_if_not_exists;
DELIMITER //
CREATE PROCEDURE create_index_if_not_exists()
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.statistics
    WHERE table_schema = 'librarydb'
      AND table_name   = 'students'
      AND index_name   = 'idx_student_name'
  ) THEN
    CREATE INDEX idx_student_name ON students(student_name);
  END IF;
END //
DELIMITER ;
CALL create_index_if_not_exists();
DROP PROCEDURE IF EXISTS create_index_if_not_exists;


-- ── Step 4: Verify the table structure ──────────────────────
-- Run these manually to confirm everything looks correct.
-- DESCRIBE students;
-- SHOW CREATE TABLE students;


-- ── Step 5: Sample test data (optional) ─────────────────────
-- Insert a few rows to verify the app displays data correctly.
-- Remove or comment out before going live.

INSERT INTO students (student_name, book_name, due_days, fine)
VALUES
    ('Rahul Sharma',  'Core Java Volume I',                  3,  6.00),
    ('Priya Patel',   'Database Management Systems',          8, 40.00),
    ('Amit Kumar',    'Operating System Concepts',           12, 120.00),
    ('Sneha Singh',   'Introduction to Algorithms',           0,  0.00),
    ('Vikram Rao',    'Computer Networks by Tanenbaum',       5, 10.00);

-- Verify the inserted rows
SELECT * FROM students;

-- ================================================================
-- Expected output of SELECT:
-- +----+--------------+-------------------------------+----------+--------+---------------------+
-- | id | student_name | book_name                     | due_days | fine   | created_at          |
-- +----+--------------+-------------------------------+----------+--------+---------------------+
-- |  1 | Rahul Sharma  | Core Java Volume I           |        3 |   6.00 | 2024-01-01 10:00:00 |
-- |  2 | Priya Patel   | Database Management Systems  |        8 |  40.00 | 2024-01-01 10:00:00 |
-- ...
-- ================================================================
