-- SQL | Buổi 02
-- Tối ưu Testing_System_1
-- SQL | Buổi 01
CREATE DATABASE IF NOT EXISTS Testing_System_2;
USE Testing_System_2;

-- Bài 1
Create table Department(
                           DepartmentID INT auto_increment PRIMARY KEY,
                           DepartmentName NVARCHAR(30) NOT NULL UNIQUE
);

-- Bai 2
Create table `Position`(
                           PositionID INT auto_increment PRIMARY KEY,
                           PositionName NVARCHAR(30) NOT NULL UNIQUE
);

-- Bai 3
Create table `Account`(
                          AccountID INT auto_increment PRIMARY KEY,
                          Email NVARCHAR(30) NOT NULL UNIQUE,
                          Username NVARCHAR(30) NOT NULL UNIQUE,
                          FullName NVARCHAR(30) NOT NULL,
                          DepartmentID INT NOT NULL,
                          PositionID INT NOT NULL,
                          CreateDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

                          FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID),
                          FOREIGN KEY (PositionID) REFERENCES `Position`(PositionID)
);


-- Bai 4
Create table `Group` (
                         GroupID INT auto_increment PRIMARY KEY,
                         GroupName NVARCHAR(30) NOT NULL UNIQUE,
                         CreatorID INT NOT NULL,
                         CreateDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

                         FOREIGN KEY (CreatorID) REFERENCES `Account`(AccountID)
);

-- Bai 5
Create table `GroupAccount`(
                               GroupID INT,
                               AccountID INT NOT NULL,
                               JoinDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                               PRIMARY KEY (GroupID, AccountID),

                               FOREIGN KEY (GroupID) REFERENCES `Group`(GroupID),
                               FOREIGN KEY (AccountID) REFERENCES `Account`(AccountID)
);

-- Bai 6
Create table `TypeQuestion`(
                               TypeID INT auto_increment PRIMARY KEY,
                               TypeName NVARCHAR(30) NOT NULL UNIQUE
);

-- Bai 7
Create table `CategoryQuestion`(
                                   CategoryID INT auto_increment PRIMARY KEY,
                                   CategoryName NVARCHAR(30) NOT NULL UNIQUE
);

-- Bai 8
Create table `Question`(
                           QuestionID INT auto_increment PRIMARY KEY,
                           Content NVARCHAR(30) NOT NULL,
                           CategoryID INT NOT NULL,
                           TypeID INT NOT NULL,
                           CreatorID INT NOT NULL,
                           CreateDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

                           FOREIGN KEY (CategoryID) REFERENCES `CategoryQuestion`(CategoryID),
                           FOREIGN KEY (TypeID) REFERENCES `TypeQuestion`(TypeID),
                           FOREIGN KEY (CreatorID) REFERENCES `Account`(AccountID)
);

-- Bai 9
Create table Answer(
                       AnswerID INT auto_increment PRIMARY KEY,
                       Content NVARCHAR(30) NOT NULL,
                       QuestionID INT NOT NULL,
                       isCorrect BOOLEAN NOT NULL DEFAULT FALSE,

                       FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID)
);

-- Bai 10
Create table Exam(
                     ExamID INT auto_increment PRIMARY KEY,
                     Code NVARCHAR(30) NOT NULL UNIQUE,
                     Title NVARCHAR(100) NOT NULL,
                     CategoryID INT NOT NULL,
                     Duration INT NOT NULL,
                     CreatorID INT NOT NULL,
                     CreateDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

                     FOREIGN KEY (CategoryID) REFERENCES CategoryQuestion(CategoryID),
                     FOREIGN KEY (CreatorID) REFERENCES `Account`(AccountID)
);

-- Bai 11
Create table ExamQuestion(
                             ExamID INT NOT NULL,
                             QuestionID INT NOT NULL,
                             PRIMARY KEY (ExamID, QuestionID),

                             FOREIGN KEY (ExamID) REFERENCES Exam(ExamID),
                             FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID)
);

SHOW TABLES;


-- Insert dữ liệu
INSERT INTO Department(DepartmentName)
    VALUES('Phòng IT'),
          ('Phòng Kế toán'),
          ('Phòng Nhân sự'),
          ('Phòng Triển khai'),
          ('Phòng Marketing');

SELECT * FROM Department;

INSERT INTO `Position`(PositionName)
VALUE ('Developer'),
    ('Tester'),
    ('PO'),
    ('Project Manager'),
    ('Business Analyst');

SELECT * FROM `Position`;

INSERT INTO `Account`(Email, Username, FullName, DepartmentID, PositionID)
VALUES('huyigiang099@gmail.com', 'huygiang099', 'Nguyễn Huy Giang', 1, 1),
    ('dangminh0712@gmail.com', 'dagmninh0712', 'Đặng Thị Thanh Minh', 1, 2),
    ('myanh12@gmail.com', 'myanh12', 'Trần Mỹ Anh', 4, 5),
    ('dangtiendong@gmail.com', 'tiendong', 'Đặng Tiến Đông', 4, 4),
    ('huytruong@gmail.com', 'huytruong', 'Nguyễn Huy Trường', 1, 3);

SELECT * FROM `Account`;

INSERT INTO `Group` (GroupName, CreatorID)
VALUES
    ('Lemon Care Backend', 1),
    ('Lemon Care Testing', 2),
    ('HIS Integration', 3),
    ('Lemon Care Management', 4),
    ('Java Backend Learning', 5);

SELECT * FROM `Group`;

INSERT INTO GroupAccount (GroupID, AccountID)
VALUES
    (1, 1),
    (1, 4),
    (2, 2),
    (3, 3),
    (5, 5);

SELECT * FROM GroupAccount;

INSERT INTO TypeQuestion (TypeName)
VALUES
    ('Essay'),
    ('Multiple-Choice'),
    ('True-False'),
    ('Fill in the Blank'),
    ('Coding');

SELECT * FROM TypeQuestion;


INSERT INTO CategoryQuestion (CategoryName)
VALUES
    ('Java Core'),
    ('Spring Boot'),
    ('MySQL'),
    ('RESTful API'),
    ('Git & GitHub');

SELECT * FROM CategoryQuestion;


INSERT INTO Question (Content, CategoryID, TypeID, CreatorID)
VALUES
    ('IF NOT EXISTS có ý nghĩa gì?', 3, 1, 1),
    ('Thêm dữ liệu bằng lệnh nào?', 3, 1, 5),
    ('Primary Key cho phép NULL?', 3, 3, 2),
    ('Xem dữ liệu bằng lệnh nào?', 3, 1, 3),
    ('Xoá database bằng lệnh nào?', 3, 1, 4);
SELECT * FROM Question;



INSERT INTO Answer (Content, QuestionID, isCorrect)
VALUES
    ('Nếu chưa tồn tại', 1, TRUE),
    ('INSERT INTO', 2, TRUE),
    ('Không', 3, TRUE),
    ('SELECT', 4, TRUE),
    ('DROP DATABASE', 5, TRUE);

SELECT * FROM Answer;


INSERT INTO Exam (Code, Title, CategoryID, Duration, CreatorID)
VALUES
    ('JAVA001', 'Kiểm tra Java Core cơ bản', 1, 60, 1),
    ('SPRING001', 'Kiểm tra Spring Boot', 2, 90, 5),
    ('SQL001', 'Kiểm tra cơ sở dữ liệu MySQL', 3, 45, 2),
    ('API001', 'Đánh giá kiến thức RESTful API', 4, 60, 3),
    ('GIT001', 'Kiểm tra Git và GitHub', 5, 30, 4);

SELECT * FROM Exam;


INSERT INTO ExamQuestion (ExamID, QuestionID)
VALUES
    (3, 1),
    (3, 2),
    (3, 3),
    (3, 4),
    (3, 5);

SELECT * FROM ExamQuestion;

