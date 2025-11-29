-- TASK 1: CREATE TABLES WITH CONSTRAINTS

SHOW DATABASES;
CREATE DATABASE fest_management;
SHOW DATABASES;
USE DATABASE fest_management;

-- 1. FEST table
CREATE TABLE Fest (
Fest_id INT PRIMARY KEY,
Fest_name VARCHAR(100) NOT NULL,
Year YEAR NOT NULL,
Head_teamID INT
);

-- 2. TEAMS table
CREATE TABLE Teams (
Team_ID INT PRIMARY KEY,
Team_Name VARCHAR(100) NOT NULL,
Team_Type ENUM('MNG', 'ORG') NOT NULL DEFAULT 'ORG',
Fest_ID INT NOT NULL,
FOREIGN KEY (Fest_ID) REFERENCES Fest(Fest_ID) ON DELETE CASCADE
);

-- 3. MEMBERS table
CREATE TABLE Members (
Mem_ID INT PRIMARY KEY,
Mem_name VARCHAR(100) NOT NULL,
DOB DATE NOT NULL,
super_MemID INT,
Team_ID INT NOT NULL,
FOREIGN KEY (super_MemID) REFERENCES Members(Mem_ID),
FOREIGN KEY (Team_ID) REFERENCES Teams(Team_ID)
);

-- 4. EVENT table
CREATE TABLE Event (
Event_ID INT PRIMARY KEY,
Event_Name VARCHAR(100) NOT NULL,
Building VARCHAR(50),
Floor VARCHAR(20),
Room_no VARCHAR(20),
Price DECIMAL(10,2) NOT NULL CHECK (Price <= 1500),
Team_ID INT NOT NULL,
FOREIGN KEY (Team_ID) REFERENCES Teams(Team_ID) ON DELETE CASCADE
);

-- 5. EVENT_CONDUCTION table
CREATE TABLE Event_conduction (
Event_ID INT,
Date_of_conduction DATE NOT NULL,
PRIMARY KEY (Event_ID, Date_of_conduction),
FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID) ON DELETE CASCADE
);

-- 6. PARTICIPANTS table
CREATE TABLE Participants (
SRN VARCHAR(15) PRIMARY KEY,
Name VARCHAR(100) NOT NULL,
Department VARCHAR(100) NOT NULL,
Semester INT NOT NULL CHECK (Semester >= 1 AND Semester <= 8),
Gender ENUM('M', 'F', 'O') NOT NULL
);

-- 7. VISITORS table
CREATE TABLE Visitors (
Visitor_ID INT PRIMARY KEY,
Name VARCHAR(100) NOT NULL,
SRN VARCHAR(20),
Age INT NOT NULL,
Gender ENUM('M', 'F', 'O') NOT NULL,
FOREIGN KEY (SRN) REFERENCES Participants(SRN)
);

-- 8. REGISTRATION table
CREATE TABLE Registration (
Registration_ID INT,
Event_ID INT,
SRN VARCHAR(20),
PRIMARY KEY (Registration_ID, Event_ID, SRN),
FOREIGN KEY (Event_ID) REFERENCES Event(Event_ID) ON DELETE CASCADE,
FOREIGN KEY (SRN) REFERENCES Participants(SRN)
);

-- 9. STALL table
CREATE TABLE Stall (
Stall_ID INT PRIMARY KEY,
Name VARCHAR(100) NOT NULL,
Fest_ID INT NOT NULL,
FOREIGN KEY (Fest_ID) REFERENCES Fest(Fest_ID) ON DELETE CASCADE
);

-- 10. ITEM table
CREATE TABLE Item (
Item_Name VARCHAR(100) PRIMARY KEY,
Type ENUM('Veg', 'Non-veg') NOT NULL
);

-- 11. STALL_ITEMS table
CREATE TABLE Stall_items (
Stall_ID INT,
Item_name VARCHAR(100),
Price_per_unit DECIMAL(10,2) NOT NULL,
Total_quantity INT NOT NULL,
PRIMARY KEY (Stall_ID, Item_name),
FOREIGN KEY (Stall_ID) REFERENCES Stall(Stall_ID),
FOREIGN KEY (Item_name) REFERENCES Item(Item_name)
);

-- 12. PURCHASED table
CREATE TABLE Purchased (
Purchase_ID INT PRIMARY KEY,
SRN VARCHAR(20) NOT NULL,
Stall_ID INT NOT NULL,
Item_name VARCHAR(100),
Timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
Quantity INT,
FOREIGN KEY (SRN) REFERENCES Participants(SRN),
FOREIGN KEY (Stall_ID, Item_name) REFERENCES Stall_items(Stall_ID, Item_name)
);


-- TASK 2: TABLE MODIFICATIONS

-- 1. Modify gender datatype and position in Participant table
ALTER TABLE Participant 
MODIFY COLUMN Gender ENUM('M', 'F', 'O') NOT NULL AFTER Name;

-- Also modify Visitor table gender for consistency
ALTER TABLE Visitor 
MODIFY COLUMN Gender ENUM('M', 'F', 'O') NOT NULL AFTER Name;

-- 2. Set default price to 50 and make it NOT NULL for Item table
ALTER TABLE Item 
MODIFY COLUMN Price DECIMAL(10,2) NOT NULL DEFAULT 50;

ALTER TABLE Stall_items 
MODIFY COLUMN Price_per_unit DECIMAL(10,2) NOT NULL DEFAULT 50;

-- 3. Add max_stocks constraint (max 150 units per item per stall)
ALTER TABLE Stall_items
MODIFY Total_quantity INT NOT NULL,
ADD CONSTRAINT Max_stocks CHECK (Total_quantity <= 150);

-- 4. Rename Event_Conduction table to Event_Schedule
RENAME TABLE Event_conduction TO Event_schedule;

-- 5. Move Date_of_Conduction column to first position in Event_Schedule
ALTER TABLE Event_schedule 
MODIFY COLUMN Date_of_Conduction DATE NOT NULL FIRST;