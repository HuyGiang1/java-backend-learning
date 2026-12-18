-- SQL | Buổi 01
CREATE DATABASE Testing_System;
USE Testing_System;

-- Bài 1
Create table Department(
    DepartmentID INT auto_increment PRIMARY KEY,
    DepartmentName varchar(30) NOT NULL UNIQUE
);

-- Bai 2
Create table `Position`(
    PositionID INT auto_increment PRIMARY KEY,
    PositionName varchar(30) NOT NULL UNIQUE
);

-- Bai 3
Create table `Account`(
    AccountID INT auto_increment PRIMARY KEY,
    Email varchar(30) NOT NULL UNIQUE,
    Username varchar(30) NOT NULL UNIQUE,
    FullName varchar(30) NOT NULL,
    DepartmentID INT NOT NULL,
    PositionID INT NOT NULL,
    CreateDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID),
    FOREIGN KEY (PositionID) REFERENCES `Position`(PositionID)
);


-- Bai 4
Create table `Group` (
    GroupID INT auto_increment PRIMARY KEY,
    GroupName varchar(30) NOT NULL UNIQUE,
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
    TypeName varchar(30) NOT NULL UNIQUE
);

-- Bai 7
Create table `CategoryQuestion`(
    CategoryID INT auto_increment PRIMARY KEY,
    CategoryName varchar(30) NOT NULL UNIQUE
);

-- Bai 8
Create table `Question`(
    QuestionID INT auto_increment PRIMARY KEY,
    Content varchar(30) NOT NULL,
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
    Content varchar(30) NOT NULL,
    QuestionID INT NOT NULL,
    isCorrect BOOLEAN NOT NULL DEFAULT FALSE,

    FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID)
);

-- Bai 10
Create table Exam(
    ExamID INT auto_increment PRIMARY KEY,
    Code varchar(30) NOT NULL UNIQUE,
    Title varchar(100) NOT NULL,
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