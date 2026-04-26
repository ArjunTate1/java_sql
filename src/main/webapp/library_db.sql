-- ============================================================
-- Library Management System - MySQL Database Setup Script
-- Run this in MySQL Workbench or via: mysql -u root -p < library_db.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS library_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE library_db;

-- ---- USERS TABLE ----
CREATE TABLE IF NOT EXISTS users (
  user_id   INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name      VARCHAR(100) NOT NULL,
  email     VARCHAR(150) NOT NULL UNIQUE,
  password  CHAR(64)     NOT NULL,          -- SHA2-256 hex
  role      ENUM('admin','student') NOT NULL DEFAULT 'student',
  phone     VARCHAR(20),
  created_at DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Default admin account  (password = Admin@123)
INSERT IGNORE INTO users (name, email, password, role, phone)
VALUES (
  'Administrator',
  'admin@lib.com',
  SHA2('Admin@123', 256),
  'admin',
  '9000000000'
);

-- ---- BOOKS TABLE ----
CREATE TABLE IF NOT EXISTS books (
  book_id    INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  title      VARCHAR(255) NOT NULL,
  author     VARCHAR(150) NOT NULL,
  category   VARCHAR(100),
  isbn       VARCHAR(20)  UNIQUE,
  quantity   INT          NOT NULL DEFAULT 1,
  available  INT          NOT NULL DEFAULT 1,
  added_date DATE         NOT NULL DEFAULT (CURDATE())
);

-- ---- ISSUE_BOOKS TABLE ----
CREATE TABLE IF NOT EXISTS issue_books (
  issue_id      INT  NOT NULL AUTO_INCREMENT PRIMARY KEY,
  user_id       INT  NOT NULL,
  book_id       INT  NOT NULL,
  issue_date    DATE NOT NULL DEFAULT (CURDATE()),
  return_date   DATE NOT NULL,           -- expected return date
  actual_return DATE,                    -- actual return date (NULL until returned)
  fine          DOUBLE NOT NULL DEFAULT 0,
  status        ENUM('issued','returned') NOT NULL DEFAULT 'issued',
  FOREIGN KEY (user_id) REFERENCES users(user_id)  ON DELETE CASCADE,
  FOREIGN KEY (book_id) REFERENCES books(book_id)  ON DELETE CASCADE
);

-- ---- PAYMENTS TABLE ----
CREATE TABLE IF NOT EXISTS payments (
  payment_id   INT       NOT NULL AUTO_INCREMENT PRIMARY KEY,
  issue_id     INT       NOT NULL,
  amount       DOUBLE    NOT NULL,
  payment_date DATETIME  NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status       ENUM('pending','paid') NOT NULL DEFAULT 'pending',
  FOREIGN KEY (issue_id) REFERENCES issue_books(issue_id) ON DELETE CASCADE
);

SELECT 'Database setup complete!' AS message;
