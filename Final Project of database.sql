CREATE DATABASE Database_project;
USE Database_project;

CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
	RoomID INT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Status VARCHAR(20) DEFAULT 'Active' CHECK (Status IN ('Active','Inactive')),
    AdmissionDate DATE DEFAULT GETDATE(),
    City VARCHAR(100)
);
GO
UPDATE Students
SET Phone = '+92' + RIGHT(Phone,10);

ALTER TABLE Students
ADD CONSTRAINT chk_phone_pak
CHECK (Phone LIKE '+92[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]');

ALTER TABLE Students
ADD CONSTRAINT chk_email
CHECK (Email LIKE '%_@_%._%');



INSERT INTO Students (Name, Email, Phone, City)
VALUES
('Ali Khan','ali1@gmail.com','03001234567','Lahore'),
('Ahmed Raza','ahmed2@gmail.com','03011234567','Karachi'),
('Usman Tariq','usman3@gmail.com','03021234567','Islamabad'),
('Hamza Ali','hamza4@gmail.com','03031234567','Faisalabad'),
('Bilal Ahmed','bilal5@gmail.com','03041234567','Multan'),
('Saad Khan','saad6@gmail.com','03051234567','Peshawar'),
('Zain Malik','zain7@gmail.com','03061234567','Lahore'),
('Hassan Raza','hassan8@gmail.com','03071234567','Karachi'),
('Umar Farooq','umar9@gmail.com','03081234567','Sialkot'),
('Danish Ali','danish10@gmail.com','03091234567','Quetta'),
('Fahad Khan','fahad11@gmail.com','03101234567','Gujranwala'),
('Shahzaib Malik','shahzaib12@gmail.com','03111234567','Hyderabad');
GO

CREATE TABLE Rooms (
    RoomID INT IDENTITY(1,1) PRIMARY KEY,
    RoomNumber VARCHAR(10) UNIQUE,
    Capacity INT NOT NULL,
    Occupied INT DEFAULT 0,
    RoomType VARCHAR(20) CHECK (RoomType IN ('Single','Double','Triple'))
);
GO

ALTER TABLE Rooms
ADD CONSTRAINT chk_room_capacity
CHECK (Occupied <= Capacity);



INSERT INTO Rooms (RoomNumber, Capacity, RoomType)
VALUES ('A1',4,'Double'),('A2',6,'Single'),('B1',5,'Triple'),('B2',2,'Double');
GO

CREATE TABLE Allocations (
    AllocationID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    RoomID INT,
    AllocationDate DATE DEFAULT GETDATE(),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
);
GO

ALTER TABLE Allocations
ADD CONSTRAINT unique_student_allocation
UNIQUE (StudentID);

CREATE TABLE Allocations_Backup (
    BackupID INT IDENTITY(1,1) PRIMARY KEY,
    AllocationID INT,
    StudentID INT,
    RoomID INT,
    AllocationDate DATE,
    BackupTime DATETIME DEFAULT GETDATE()
);
GO

CREATE TABLE Fees (
    FeeID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    Amount DECIMAL(10,2),
    Fine DECIMAL(10,2) DEFAULT 0,
    Status VARCHAR(20) CHECK (Status IN ('Paid','Unpaid')),
    DueDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
GO
ALTER TABLE Fees
ADD CONSTRAINT chk_fee_amount
CHECK (Amount > 0 AND Fine >= 0);

CREATE TABLE Fees_Backup (
    BackupID INT IDENTITY(1,1) PRIMARY KEY,
    FeeID INT,
    StudentID INT,
    Amount DECIMAL(10,2),
    Fine DECIMAL(10,2),
    Status VARCHAR(20),
    DueDate DATE,
    BackupTime DATETIME DEFAULT GETDATE()
);
GO

INSERT INTO Fees (StudentID, Amount, Status, DueDate)
VALUES
(1,5000,'Unpaid','2026-04-01'),
(2,6000,'Paid','2026-04-01'),
(3,4000,'Unpaid','2026-04-01'),
(4,5000,'Paid','2026-04-01'),
(5,6000,'Unpaid','2026-04-01'),
(6,4000,'Paid','2026-04-01'),
(7,5000,'Unpaid','2026-04-01'),
(8,6000,'Paid','2026-04-01'),
(9,4000,'Unpaid','2026-04-01'),
(10,5000,'Paid','2026-04-01'),
(11,6000,'Unpaid','2026-04-01'),
(12,4000,'Paid','2026-04-01');
GO

CREATE TABLE Complaints (
    ComplaintID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    Description VARCHAR(MAX),
    Status VARCHAR(20) DEFAULT 'Pending' CHECK (Status IN ('Pending','Resolved')),
    CreatedAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
GO

ALTER TABLE Complaints
ADD CONSTRAINT chk_complaint_desc
CHECK (LEN(Description) > 0);

INSERT INTO Complaints (StudentID, Description)
VALUES
(1,'Fan not working'),
(3,'Water issue'),
(5,'Internet slow'),
(7,'Room cleaning needed'),
(9,'Light problem'),
(11,'Bed issue');
GO

CREATE TABLE Visitors (
    VisitorID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    VisitorName VARCHAR(100),
    EntryTime DATETIME DEFAULT GETDATE(),
    ExitTime DATETIME NULL,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
GO

ALTER TABLE Visitors
ADD CONSTRAINT chk_visit_time
CHECK (ExitTime IS NULL OR ExitTime >= EntryTime);



INSERT INTO Visitors (StudentID, VisitorName)
VALUES
(1,'Ali Father'),
(2,'Ahmed Brother'),
(3,'Usman Friend'),
(4,'Hamza Uncle'),
(5,'Bilal Cousin');
GO

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) UNIQUE,
    Password VARCHAR(50),
    Role VARCHAR(20) CHECK (Role IN ('Admin','Warden','Student'))
);
GO

INSERT INTO Users (Username, Password, Role)
VALUES
('admin','123','Admin'),
('warden1','123','Warden'),
('student1','123','Student'),
('student2','123','Student');
GO

CREATE TABLE MessMenu (
    MenuID INT IDENTITY(1,1) PRIMARY KEY,
    MealType VARCHAR(20),
    MenuDate DATE,
    Description VARCHAR(255)
);
GO

CREATE TABLE MealAttendance (
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    MealDate DATE,
    Breakfast BIT DEFAULT 0,
    Lunch BIT DEFAULT 0,
    Dinner BIT DEFAULT 0,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
GO

ALTER TABLE MealAttendance
ADD CONSTRAINT chk_meal_values
CHECK (
    Breakfast IN (0,1) AND
    Lunch IN (0,1) AND
    Dinner IN (0,1)
);

INSERT INTO MealAttendance (StudentID, MealDate, Breakfast, Lunch, Dinner)
VALUES
(1,'2026-03-01',1,1,1),
(2,'2026-03-01',1,0,1),
(3,'2026-03-01',1,1,0),
(4,'2026-03-01',0,1,1),
(5,'2026-03-01',1,1,1),
(6,'2026-03-01',1,0,0),
(7,'2026-03-01',0,1,1),
(8,'2026-03-01',1,1,1),
(9,'2026-03-01',1,0,1),
(10,'2026-03-01',1,1,0),
(11,'2026-03-01',0,1,1),
(12,'2026-03-01',1,1,1);
GO

CREATE TABLE MessBills (
    BillID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT,
    Month INT,
    Year INT,
    TotalMeals INT,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
GO

CREATE TRIGGER trg_UpdateRoom
ON Allocations
AFTER INSERT
AS
BEGIN
    UPDATE Rooms
    SET Occupied = Occupied + 1
    WHERE RoomID IN (SELECT RoomID FROM inserted);

    INSERT INTO Allocations_Backup (AllocationID, StudentID, RoomID, AllocationDate)
    SELECT AllocationID, StudentID, RoomID, AllocationDate
    FROM inserted;
END;
GO

CREATE TRIGGER trg_AddFine
ON Fees
AFTER INSERT
AS
BEGIN
    UPDATE Fees
SET Fine = CASE 
    WHEN DueDate < GETDATE() AND Status = 'Unpaid' 
    THEN DATEDIFF(DAY, DueDate, GETDATE()) * 50
    ELSE 0
END
    WHERE FeeID IN (SELECT FeeID FROM inserted);

    INSERT INTO Fees_Backup (FeeID, StudentID, Amount, Fine, Status, DueDate)
    SELECT FeeID, StudentID, Amount, Fine, Status, DueDate
    FROM inserted;
END;
GO

CREATE PROCEDURE AssignRoom
    @StudentID INT
AS
BEGIN
    DECLARE @RoomID INT;

    SELECT TOP 1 @RoomID = RoomID
    FROM Rooms
    WHERE Occupied < Capacity;

    IF @RoomID IS NOT NULL
    BEGIN
        UPDATE Students SET RoomID = @RoomID WHERE StudentID = @StudentID;

        INSERT INTO Allocations (StudentID, RoomID)
        VALUES (@StudentID, @RoomID);
    END
    ELSE
        PRINT 'No rooms available';
END;
GO

CREATE TRIGGER trg_Allocations_Validation
ON Allocations
INSTEAD OF INSERT
AS
BEGIN
    -- Inactive student check
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Students s ON i.StudentID = s.StudentID
        WHERE s.Status = 'Inactive'
    )
    BEGIN
        PRINT 'Inactive student cannot be allocated a room!';
        RETURN;
    END

    -- Room full check
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Rooms r ON i.RoomID = r.RoomID
        WHERE r.Occupied >= r.Capacity
    )
    BEGIN
        PRINT 'Room is already full!';
        RETURN;
    END

    -- Valid insert
    INSERT INTO Allocations (StudentID, RoomID)
    SELECT StudentID, RoomID FROM inserted;
END;

CREATE PROCEDURE PayFee
    @StudentID INT
AS
BEGIN
    UPDATE Fees
    SET Status = 'Paid'
    WHERE StudentID = @StudentID;
END;
GO

CREATE PROCEDURE GenerateMessBill
    @StudentID INT,
    @Month INT,
    @Year INT
AS
BEGIN
    DECLARE @TotalMeals INT;

    SELECT @TotalMeals = 
        SUM(CAST(Breakfast AS INT) + CAST(Lunch AS INT) + CAST(Dinner AS INT))
    FROM MealAttendance
    WHERE StudentID = @StudentID
    AND MONTH(MealDate) = @Month
    AND YEAR(MealDate) = @Year;

    INSERT INTO MessBills (StudentID, Month, Year, TotalMeals, TotalAmount)
    VALUES (@StudentID, @Month, @Year, @TotalMeals, @TotalMeals * 150);
END;
GO

CREATE PROCEDURE LeaveHostel
    @StudentID INT
AS
BEGIN
    DECLARE @RoomID INT;

    SELECT @RoomID = Students.RoomID 
    FROM Students 
    WHERE Students.StudentID = @StudentID;

    INSERT INTO Allocations_Backup (AllocationID, StudentID, RoomID, AllocationDate)
    SELECT AllocationID, StudentID, RoomID, AllocationDate
    FROM Allocations
    WHERE StudentID = @StudentID;

    DELETE FROM Allocations 
    WHERE StudentID = @StudentID;

    UPDATE Rooms
    SET Occupied = Occupied - 1
    WHERE RoomID = @RoomID;

    UPDATE Students
    SET RoomID = NULL,
        Status = 'Inactive'
    WHERE StudentID = @StudentID;

    PRINT 'Student left hostel successfully';
END;
GO

CREATE PROCEDURE SearchStudentByName
    @Name VARCHAR(100)
AS
BEGIN
    SELECT *
    FROM Students
    WHERE Name LIKE '%' + @Name + '%';
END;
GO

CREATE FUNCTION CalculateRent (@StudentID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Rent INT;

    SELECT @Rent = 
        CASE 
            WHEN Rooms.RoomType = 'Single' THEN 8000
            WHEN Rooms.RoomType = 'Double' THEN 6000
            WHEN Rooms.RoomType = 'Triple' THEN 4000
            ELSE 0
        END
    FROM Students
    JOIN Rooms ON Students.RoomID = Rooms.RoomID
    WHERE Students.StudentID = @StudentID;

    RETURN @Rent;
END;
GO

CREATE VIEW StudentRoomView AS
SELECT Students.Name, Rooms.RoomNumber, Rooms.RoomType
FROM Students
LEFT JOIN Rooms ON Students.RoomID = Rooms.RoomID;
GO


CREATE VIEW FeeStatusView AS
SELECT Students.Name, Fees.Amount, Fees.Fine, Fees.Status
FROM Fees
JOIN Students ON Fees.StudentID = Students.StudentID;
GO


CREATE VIEW MessSummary AS
SELECT Students.Name, MessBills.TotalMeals, MessBills.TotalAmount
FROM MessBills
JOIN Students ON MessBills.StudentID = Students.StudentID;
GO

CREATE VIEW AvailableRooms AS
SELECT Rooms.RoomID, Rooms.RoomNumber, Rooms.Capacity, Rooms.Occupied,
       (Rooms.Capacity - Rooms.Occupied) AS AvailableSeats
FROM Rooms
WHERE Rooms.Occupied < Rooms.Capacity;
GO

CREATE VIEW CityReport AS
SELECT Students.City, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Students.City;
GO

EXEC AssignRoom 1;
EXEC AssignRoom 2;
EXEC AssignRoom 3;
EXEC AssignRoom 4;
EXEC AssignRoom 5;
EXEC AssignRoom 6;
EXEC AssignRoom 7;
EXEC AssignRoom 8;
EXEC AssignRoom 9;
EXEC AssignRoom 10;
EXEC AssignRoom 11;
EXEC AssignRoom 12;

EXEC GenerateMessBill 1,3,2026;
EXEC GenerateMessBill 2,3,2026;
EXEC GenerateMessBill 3,3,2026;
EXEC GenerateMessBill 4,3,2026;
EXEC GenerateMessBill 5,3,2026;
EXEC GenerateMessBill 6,3,2026;
EXEC GenerateMessBill 7,3,2026;
EXEC GenerateMessBill 8,3,2026;
EXEC GenerateMessBill 9,3,2026;
EXEC GenerateMessBill 10,3,2026;
EXEC GenerateMessBill 11,3,2026;
EXEC GenerateMessBill 12,3,2026;

SELECT * FROM Allocations_Backup;

SELECT * FROM Fees_Backup;

SELECT * FROM Fees;

SELECT * FROM StudentRoomView;

SELECT * FROM FeeStatusView;

SELECT * FROM MessSummary;

SELECT * FROM AvailableRooms;

SELECT * FROM CityReport;

SELECT dbo.CalculateRent(1);

EXEC SearchStudentByName 'Ali';

EXEC LeaveHostel 1;

select *from Complaints

INSERT INTO Students (Name, Email, Phone, City)
VALUES ('Test','wrongemail','123','Lahore');