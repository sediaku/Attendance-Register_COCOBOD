CREATE DATABASE IF NOT EXISTS Attendance;

USE Attendance;

CREATE TABLE Users(
StaffID INT AUTO_INCREMENT PRIMARY KEY ,
StaffName VARCHAR(255) NOT NULL,
StaffEmail VARCHAR(255) NOT NULL UNIQUE ,
StaffPassword VARCHAR(255) NOT NULL,
PersonRole  ENUM('Admin','Staff') DEFAULT 'Staff'
);

CREATE TABLE Attendance(
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    AttendanceRecorded BOOLEAN DEFAULT FALSE,
    LoginDate Date NOT NULL,
    LoginTime Time,
    StaffID int NOT NULL,
    AttendanceStatus ENUM('Present','Late','Absent','Excused','On Leave') DEFAULT 'Present',
    CONSTRAINT Staff_AT
    FOREIGN KEY (StaffID)
    REFERENCES Users(StaffID),

    CONSTRAINT Unique_Daily_Attendance
    UNIQUE (StaffID, LoginDate)
);