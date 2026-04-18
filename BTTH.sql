CREATE DATABASE university_exam;
USE university_exam;

CREATE TABLE student(
	stuId INT PRIMARY KEY AUTO_INCREMENT,
	stuName VARCHAR(50) NOT NULL,
	stuBirth DATE,
	stuEmail VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE teacher(
	teaId INT PRIMARY KEY AUTO_INCREMENT,
	teaName VARCHAR(50) NOT NULL,
	teaEmail VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course(
	couId INT PRIMARY KEY AUTO_INCREMENT,
	couName VARCHAR(50) NOT NULL,
    couDes TEXT,
    couLes INT CHECK(couLes > 0),
    idTea INT,
    FOREIGN KEY(idTea) REFERENCES teacher(teaId)
);
CREATE TABLE Enrollment(
	student_id VARCHAR(10),
    course_id VARCHAR(10),
    enroll_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (student_id, course_id), 
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
CREATE TABLE Score(
	student_id VARCHAR(10),
    course_id VARCHAR(10),
    PRIMARY KEY (student_id, course_id), 
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    final_exam DECIMAL(2,0) CHECK (final_exam > 0 AND final_exam < 10),
    midterm_exam DECIMAL(2,0) CHECK (final_exam > 0 AND final_exam < 10)
);

