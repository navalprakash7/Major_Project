CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Admin Table
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL
);

-- Specialist Table
CREATE TABLE specialist (
    id INT AUTO_INCREMENT PRIMARY KEY,
    specialist_name VARCHAR(100) NOT NULL
);

-- Doctor Table
CREATE TABLE doctor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    qualification VARCHAR(100) NOT NULL,
    specialist VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mob_no VARCHAR(15) NOT NULL,
    password VARCHAR(100) NOT NULL
);

-- Patient/User Table
CREATE TABLE user_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL
);

-- Appointment Table
CREATE TABLE appointment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    age INT NOT NULL,
    appointment_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL,
    ph_no VARCHAR(15) NOT NULL,
    diseases VARCHAR(255) NOT NULL,
    doctor_id INT NOT NULL,
    address VARCHAR(255) NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES user_details(id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctor(id) ON DELETE CASCADE
);

-- Insert Default Admin
INSERT INTO admin (full_name, email, password) VALUES ('Admin', 'admin@gmail.com', 'admin123');
