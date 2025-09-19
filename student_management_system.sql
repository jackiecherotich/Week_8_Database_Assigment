-- ======================================================
-- STUDENT MANAGEMENT SYSTEM DATABASE
-- ======================================================

-- Drop the database if it already exists
DROP DATABASE IF EXISTS student_management;

-- Create the database
CREATE DATABASE student_management;
USE student_management;

-- ------------------------------------------------------
-- Departments Table
-- ------------------------------------------------------
CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- ------------------------------------------------------
-- Instructors Table
-- ------------------------------------------------------
CREATE TABLE instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_number VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    dept_id INT,
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- ------------------------------------------------------
-- Courses Table
-- ------------------------------------------------------
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    credits DECIMAL(3,1) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- ------------------------------------------------------
-- Course Instructors (Many-to-Many Relationship)
-- ------------------------------------------------------
CREATE TABLE course_instructors (
    course_id INT,
    instructor_id INT,
    role ENUM('lead','assistant') DEFAULT 'lead',
    PRIMARY KEY (course_id, instructor_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

-- ------------------------------------------------------
-- Class Offerings Table
-- ------------------------------------------------------
CREATE TABLE class_offerings (
    offering_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    term VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    location VARCHAR(100),
    main_instructor INT,
    capacity INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (main_instructor) REFERENCES instructors(instructor_id)
);

-- ------------------------------------------------------
-- Students Table
-- ------------------------------------------------------
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    dept_id INT,
    enrollment_date DATE NOT NULL,
    status ENUM('active','graduated','suspended') DEFAULT 'active',
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- ------------------------------------------------------
-- Student Profiles (One-to-One Relationship)
-- ------------------------------------------------------
CREATE TABLE student_profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT UNIQUE,
    date_of_birth DATE,
    gender ENUM('M','F'),
    nationality VARCHAR(50),
    national_id VARCHAR(20) UNIQUE,
    address_line1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- ------------------------------------------------------
-- Guardians Table (One-to-Many Relationship)
-- ------------------------------------------------------
CREATE TABLE guardians (
    guardian_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    full_name VARCHAR(100) NOT NULL,
    relationship VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- ------------------------------------------------------
-- Enrollments Table (Many-to-Many Relationship)
-- ------------------------------------------------------
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    offering_id INT,
    student_id INT,
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('enrolled','dropped','completed') DEFAULT 'enrolled',
    final_grade VARCHAR(5),
    FOREIGN KEY (offering_id) REFERENCES class_offerings(offering_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- ------------------------------------------------------
-- Attendance Table
-- ------------------------------------------------------
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    offering_id INT,
    student_id INT,
    attendance_date DATE NOT NULL,
    status ENUM('present','absent','excused') NOT NULL,
    notes VARCHAR(200),
    FOREIGN KEY (offering_id) REFERENCES class_offerings(offering_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- ------------------------------------------------------
-- Payments Table
-- ------------------------------------------------------
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,
    currency VARCHAR(10) DEFAULT 'KES',
    method ENUM('cash','card','mobile','bank') NOT NULL,
    reference VARCHAR(50) UNIQUE,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- ======================================================
-- SAMPLE DATA INSERTION
-- ======================================================

-- Departments
INSERT INTO departments (code, name, description) VALUES
('CS', 'Computer Science', 'Department of Computer Science'),
('EE', 'Electrical Engineering', 'Department of Electrical Engineering'),
('BA', 'Business Administration', 'Department of Business Studies');

-- Instructors
INSERT INTO instructors (emp_number, first_name, last_name, email, phone, dept_id, hire_date)
VALUES
('I1001', 'Alice', 'Mwangi', 'alice.mwangi@uni.ac.ke', '0711000001', 1, '2020-08-15'),
('I1002', 'Brian', 'Otieno', 'brian.otieno@uni.ac.ke', '0711000002', 2, '2019-01-10'),
('I1003', 'Caroline', 'Kariuki', 'caroline.kariuki@uni.ac.ke', '0711000003', 3, '2021-02-05');

-- Courses
INSERT INTO courses (course_code, title, description, credits, dept_id)
VALUES
('CS101', 'Introduction to Programming', 'Fundamentals of programming using Python', 3.0, 1),
('CS201', 'Database Systems', 'Relational database concepts and SQL', 3.0, 1),
('EE101', 'Circuit Analysis', 'Basics of electrical circuit theory', 3.0, 2),
('BA101', 'Principles of Management', 'Introduction to management concepts', 3.0, 3);

-- Course Instructors
INSERT INTO course_instructors (course_id, instructor_id, role) VALUES
(1, 1, 'lead'),
(2, 1, 'lead'),
(3, 2, 'lead'),
(4, 3, 'lead');

-- Class Offerings
INSERT INTO class_offerings (course_id, term, start_date, end_date, location, main_instructor, capacity)
VALUES
(1, '2025 Spring', '2025-01-10', '2025-05-15', 'Lab A1', 1, 60),
(2, '2025 Spring', '2025-01-10', '2025-05-15', 'Room B2', 1, 50),
(3, '2025 Spring', '2025-01-10', '2025-05-15', 'Lab E1', 2, 40),
(4, '2025 Spring', '2025-01-10', '2025-05-15', 'Room C3', 3, 100);

-- Students
INSERT INTO students (student_number, first_name, last_name, email, phone, dept_id, enrollment_date, status)
VALUES
('S2025/001', 'Daniel', 'Kamau', 'daniel.kamau@student.ac.ke', '0722000001', 1, '2025-01-01', 'active'),
('S2025/002', 'Eunice', 'Wanjiku', 'eunice.wanjiku@student.ac.ke', '0722000002', 1, '2025-01-02', 'active'),
('S2025/003', 'Felix', 'Mutiso', 'felix.mutiso@student.ac.ke', '0722000003', 2, '2025-01-03', 'active'),
('S2025/004', 'Grace', 'Njeri', 'grace.njeri@student.ac.ke', '0722000004', 3, '2025-01-04', 'active');

-- Student Profiles
INSERT INTO student_profiles (student_id, date_of_birth, gender, nationality, national_id, address_line1, city, postal_code)
VALUES
(1, '2002-04-15', 'M', 'Kenyan', '12345678', '123 Main St', 'Nairobi', '00100'),
(2, '2003-06-20', 'F', 'Kenyan', '23456789', '456 Park Rd', 'Nairobi', '00200'),
(3, '2001-11-05', 'M', 'Kenyan', '34567890', '789 Hill View', 'Mombasa', '80100'),
(4, '2002-09-10', 'F', 'Kenyan', '45678901', '101 River Rd', 'Kisumu', '40100');

-- Guardians
INSERT INTO guardians (student_id, full_name, relationship, phone, email, address)
VALUES
(1, 'Peter Kamau', 'Father', '0733000001', 'peter.kamau@example.com', '123 Main St, Nairobi'),
(2, 'Mary Wanjiku', 'Mother', '0733000002', 'mary.wanjiku@example.com', '456 Park Rd, Nairobi'),
(3, 'John Mutiso', 'Uncle', '0733000003', 'john.mutiso@example.com', '789 Hill View, Mombasa'),
(4, 'Lucy Njeri', 'Sister', '0733000004', 'lucy.njeri@example.com', '101 River Rd, Kisumu');

-- Enrollments
INSERT INTO enrollments (offering_id, student_id, status, final_grade)
VALUES
(1, 1, 'enrolled', NULL),
(1, 2, 'enrolled', NULL),
(2, 1, 'enrolled', NULL),
(3, 3, 'enrolled', NULL),
(4, 4, 'enrolled', NULL);

-- Attendance
INSERT INTO attendance (offering_id, student_id, attendance_date, status, notes)
VALUES
(1, 1, '2025-01-15', 'present', 'On time'),
(1, 2, '2025-01-15', 'absent', 'Sick'),
(2, 1, '2025-01-16', 'present', 'Participated actively'),
(3, 3, '2025-01-17', 'present', ''),
(4, 4, '2025-01-18', 'excused', 'Family emergency');

-- Payments
INSERT INTO payments (student_id, amount, currency, method, reference)
VALUES
(1, 45000.00, 'KES', 'mobile', 'MPESA12345'),
(2, 45000.00, 'KES', 'bank', 'BANK98765'),
(3, 30000.00, 'KES', 'cash', 'CASH56789'),
(4, 50000.00, 'KES', 'card', 'CARD11223');

