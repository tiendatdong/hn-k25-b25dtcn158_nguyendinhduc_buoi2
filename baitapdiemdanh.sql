CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    SubjectID INT PRIMARY KEY,
    SubjectName NVARCHAR(100) NOT NULL UNIQUE,
    Credits INT NOT NULL CHECK (Credits > 0)
);

CREATE TABLE Enrollment (
    StudentID INT NOT NULL,
    SubjectID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);
