--1
CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY(1,1),
    GroupName NVARCHAR(50) NOT NULL
)

CREATE TABLE Students (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Age INT CHECK (Age >= 16),
    GroupId INT REFERENCES Groups(Id)
)

--2
CREATE TABLE Authors (
    Id INT PRIMARY KEY IDENTITY(1,1),
    FullName NVARCHAR(100) NOT NULL
)

CREATE TABLE Books (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Title NVARCHAR(200) NOT NULL,
    Pages INT CHECK (Pages > 0),
    AuthorId INT REFERENCES Authors(Id)
)

--3
CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY(1,1),
    TeacherName NVARCHAR(100) NOT NULL
)

CREATE TABLE Courses (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CourseName NVARCHAR(100) NOT NULL,
    Hours INT CHECK (Hours >= 0),
    TeacherId INT REFERENCES Teachers(Id)
)

--4
CREATE TABLE Customers (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CustomerName NVARCHAR(100) NOT NULL
)

CREATE TABLE Orders (
    Id INT PRIMARY KEY IDENTITY(1,1),
    OrderDate DATE NOT NULL,
    Amount DECIMAL(10,2) CHECK (Amount > 0),
    CustomerId INT REFERENCES Customers(Id)
)

--5
CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) NOT NULL
)

CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) CHECK (Price >= 0),
    CategoryId INT REFERENCES Categories(Id)
)

--1 Additional
CREATE DATABASE Casino;
GO
USE Casino;
GO

CREATE TABLE Cards (
    GameDate DATE,
    WinAmount DECIMAL(10,2),
    GameDescription NVARCHAR(100),
    MachineWeight FLOAT,
    SeatsCount INT
);

INSERT INTO Cards VALUES ('2026-05-04', 500.00, 'Poker machine', 250.5, 1);
EXEC sp_rename 'Cards', 'Automate'; -- тут подивився в інтернеті як перейменувати
TRUNCATE TABLE Automate;
DROP TABLE Automate;

CREATE TABLE Automate (
    ID INT PRIMARY KEY IDENTITY(1,1),
    GameDate DATE NOT NULL,
    WinAmount DECIMAL(10,2) NOT NULL CHECK (WinAmount >= 1 AND WinAmount <= 1000000),
    GameDescription NVARCHAR(MAX) NOT NULL,
    MachineWeight FLOAT NOT NULL,
    SeatsCount INT NOT NULL
);

INSERT INTO Automate (GameDate, WinAmount, GameDescription, MachineWeight, SeatsCount)
VALUES ('2026-05-04', 1000, 'Slot Machine', 150, 1);


--3 Additional
CREATE TABLE Shops (
    ShopID INT PRIMARY KEY IDENTITY(1,1),
    ShopName NVARCHAR(100)
);

CREATE TABLE Products1 (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName NVARCHAR(100),
    Price DECIMAL(10,2),
    ShopID INT REFERENCES Shops(ShopID)
);

CREATE TABLE Buyers (
    BuyerID INT PRIMARY KEY IDENTITY(1,1),
    BuyerName NVARCHAR(100)
);

CREATE TABLE Cart (
    CartID INT PRIMARY KEY IDENTITY(1,1),
    BuyerID INT REFERENCES Buyers(BuyerID),
    ProductID INT REFERENCES Products1(ProductID),
    Quantity INT
);
    
INSERT INTO Shops VALUES ('Epicentr');
INSERT INTO Products1 VALUES ('Torch', 300.00, 1);
INSERT INTO Buyers VALUES ('Mary');
INSERT INTO Cart VALUES (1, 1, 2);

SELECT * FROM Shops;
SELECT * FROM Products1;
SELECT * FROM Buyers;
SELECT * FROM Cart;