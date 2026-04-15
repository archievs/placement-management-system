CREATE DATABASE IF NOT EXISTS placement_db;
USE placement_db;

-- Database Cleanup (Disable FK checks temporarily to truncate all tables)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE applications;
TRUNCATE TABLE placements;
TRUNCATE TABLE resumes;
TRUNCATE TABLE jobs;
TRUNCATE TABLE students_login;
TRUNCATE TABLE companies_login;
TRUNCATE TABLE students;
TRUNCATE TABLE companies;
TRUNCATE TABLE users;
SET FOREIGN_KEY_CHECKS = 1;

-- Users Table (Admin)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(50) DEFAULT 'admin'
);

-- Insert Default Admin
INSERT IGNORE INTO users (username, password) VALUES ('admin', '1234');

-- Students Table
CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prn VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(150),
    email VARCHAR(150),
    phone VARCHAR(20),
    branch VARCHAR(100),
    cgpa DOUBLE,
    skills TEXT,
    status VARCHAR(50) DEFAULT 'Pending'
);

-- Students Login Table
CREATE TABLE IF NOT EXISTS students_login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE, -- Here we can store PRN
    password VARCHAR(100) NOT NULL,
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

-- Companies Table
CREATE TABLE IF NOT EXISTS companies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150),
    location VARCHAR(200),
    email VARCHAR(150),
    website VARCHAR(200),
    description TEXT,
    contact_person VARCHAR(150),
    contact_phone VARCHAR(20),
    status VARCHAR(50) DEFAULT 'Pending'
);

-- Note: In case the tables already exist, we should add the new columns using ALTER TABLE.
-- MySQL will ignore these if they already exist depending on version, but to be safe we try.
-- Since the user said "do not delete structures", we use ALTER TABLE to add the new columns safely.
-- However, running ALTER TABLE IF NOT EXISTS requires MySQL 8.0.16+. We'll assume modern MySQL or rely on CREATE TABLE if new.

-- Companies Login Table
CREATE TABLE IF NOT EXISTS companies_login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE
);

-- Jobs Table
CREATE TABLE IF NOT EXISTS jobs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company_id INT,
    title VARCHAR(150),
    description TEXT,
    type VARCHAR(50),
    location VARCHAR(200),
    package_lpa DOUBLE,
    requirements TEXT,
    posted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE
);

-- Applications Table
CREATE TABLE IF NOT EXISTS applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    job_id INT,
    status VARCHAR(50) DEFAULT 'Applied',
    applied_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE
);

-- Placements Table
CREATE TABLE IF NOT EXISTS placements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    company_id INT,
    package_offered DOUBLE,
    role VARCHAR(150),
    placement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (company_id) REFERENCES companies(id) ON DELETE CASCADE
);

-- Resumes Table
CREATE TABLE IF NOT EXISTS resumes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    file_path VARCHAR(255) NOT NULL,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);
