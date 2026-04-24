CREATE DATABASE btsrs_ss3;
USE btsrs_ss3;

CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    Description TEXT,
    TotalSessions INT NOT NULL CHECK (TotalSessions > 0),
    InstructorID INT
);

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

ALTER TABLE Course
ADD CONSTRAINT fk_course_instructor
FOREIGN KEY (InstructorID)
REFERENCES Instructor(InstructorID);

CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollDate DATE NOT NULL,
    
    UNIQUE(StudentID, CourseID),

    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),

    UNIQUE(StudentID, CourseID),

    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

INSERT INTO Student (FullName, BirthDate, Email)
VALUES
('Nguyen Van A', '2003-01-10', 'a@gmail.com'),
('Tran Thi B', '2002-03-15', 'b@gmail.com'),
('Le Van C', '2001-07-20', 'c@gmail.com'),
('Pham Thi D', '2003-11-08', 'd@gmail.com'),
('Hoang Van E', '2002-05-30', 'e@gmail.com');

INSERT INTO Instructor (FullName, Email)
VALUES
('Teacher One', 't1@gmail.com'),
('Teacher Two', 't2@gmail.com'),
('Teacher Three', 't3@gmail.com'),
('Teacher Four', 't4@gmail.com'),
('Teacher Five', 't5@gmail.com');

INSERT INTO Course (CourseName, Description, TotalSessions, InstructorID)
VALUES
('SQL Basic', 'Hoc SQL co ban', 20, 1),
('Web Design', 'HTML CSS JS', 25, 2),
('Java Core', 'Lap trinh Java', 30, 3),
('Python Basic', 'Nhap mon Python', 22, 4),
('Database Design', 'ERD va chuan hoa', 18, 5);

INSERT INTO Enrollment (StudentID, CourseID, EnrollDate)
VALUES
(1,1,'2026-04-01'),
(1,2,'2026-04-02'),
(2,1,'2026-04-03'),
(3,3,'2026-04-04'),
(4,4,'2026-04-05');

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore)
VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9.5),
(4,4,5,6);

UPDATE Student
SET Email = 'newa@gmail.com'
WHERE StudentID = 1;

UPDATE Course
SET Description = 'Hoc SQL tu co ban den nang cao'
WHERE CourseID = 1;

UPDATE Result
SET FinalScore = 10
WHERE StudentID = 1 AND CourseID = 1;


DELETE FROM Result
WHERE StudentID = 4 AND CourseID = 4;

DELETE FROM Enrollment
WHERE StudentID = 4 AND CourseID = 4;


-- Danh sách sinh viên
SELECT * FROM Student;

-- Danh sách giảng viên
SELECT * FROM Instructor;

-- Danh sách khóa học
SELECT * FROM Course;

-- Danh sách đăng ký học
SELECT * FROM Enrollment;

-- Danh sách kết quả học tập
SELECT * FROM Result;