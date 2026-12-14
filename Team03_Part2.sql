-- Daniel McEver and Christna Maes
-- Team 3 - ITEC 3200 - 02

-- Drop and Create Schema
DROP SCHEMA IF EXISTS Section02_Team03;
CREATE SCHEMA Section02_Team03;
USE Section02_Team03;

-- Create Tables 
CREATE TABLE Artist (
Artist_ID INT NOT NULL,
Artist_Name VARCHAR(45) NOT NULL,
Artist_Genre VARCHAR(45),
CONSTRAINT PK_Artist PRIMARY KEY (Artist_ID)
);

CREATE TABLE Stage (
Stage_ID INT NOT NULL,
Stage_Name VARCHAR(45) NOT NULL,
Stage_Capacity INT,
CONSTRAINT PK_Stage PRIMARY KEY (Stage_ID)
);

CREATE TABLE Attendee (
Attendee_ID INT NOT NULL,
Attendee_FirstName VARCHAR(45) NOT NULL,
Attendee_LastName VARCHAR(45) NOT NULL,
Attendee_Email VARCHAR(100),
CONSTRAINT PK_Attendee PRIMARY KEY (Attendee_ID)
);

CREATE TABLE Performance (
Performance_ID INT NOT NULL,
Artist_Artist_ID INT NOT NULL,
Stage_Stage_ID INT NOT NULL,
Performance_Date DATE NOT NULL,
Performance_Time TIME NOT NULL,
CONSTRAINT PK_Performance PRIMARY KEY (Performance_ID),
CONSTRAINT FK_Performance_Artist FOREIGN KEY (Artist_Artist_ID) REFERENCES Artist (Artist_ID),
CONSTRAINT FK_Performance_Stage FOREIGN KEY (Stage_Stage_ID) REFERENCES Stage (Stage_ID)
);

CREATE TABLE Ticket (
Ticket_ID INT NOT NULL,
Ticket_Type VARCHAR(45) NOT NULL,
Ticket_Price DECIMAL(6,2) NOT NULL,
Attendee_Attendee_ID INT NOT NULL,
Performance_Performance_ID INT NOT NULL,
CONSTRAINT PK_Ticket PRIMARY KEY (Ticket_ID),
CONSTRAINT FK_Ticket_Attendee FOREIGN KEY (Attendee_Attendee_ID) REFERENCES Attendee (Attendee_ID),
CONSTRAINT FK_Ticket_Performance FOREIGN KEY (Performance_Performance_ID) REFERENCES Performance (Performance_ID)
);

-- Insert Data
INSERT INTO Artist (Artist_ID, Artist_Name, Artist_Genre) VALUES
(101, 'The Strokes', 'Alternative Rock'),
(102, 'Turnstile', 'Hardcore Punk'),
(103, 'Fontaines D.C.', 'Post-Punk'),
(104, 'Geese', 'Indie Rock'),
(105, 'Danny Elfman', 'Alternative'),
(201, 'Twenty One Pilots', 'Alternative'),
(202, 'Pierce The Veil', 'Post-Hardcore'),
(203, 'The Prodigy', 'Electronic'),
(204, 'Pavement', 'Indie Rock'),
(205, 'Jimmy Eat World', 'Alternative Rock'),
(301, 'Gorillaz', 'Alternative'),
(302, 'LCD Soundsystem', 'Electronic'),
(303, 'Wu-Tang Clan', 'Hip-Hop'),
(304, 'Modest Mouse', 'Indie Rock'),
(305, 'Japanese Breakfast', 'Indie Pop');

INSERT INTO Stage (Stage_ID, Stage_Name, Stage_Capacity) VALUES
(1, 'Peachtree Stage', 45000),
(2, 'Piedmont Stage', 45000),
(3, 'Ponce de Leon Stage', 25000),
(4, 'Criminal Records', 15000);

INSERT INTO Attendee
(Attendee_ID, Attendee_FirstName, Attendee_LastName, Attendee_Email) VALUES
(38472, 'Daniel', 'McEver', 'daniel.mcever@gmail.com'),
(12509, 'Christna', 'Maes', 'christna.maes@gmail.com'),
(47281, 'Logan', 'Cummings', 'logan.cummings@yahoo.com'),
(8036, 'Nat', 'Summers', 'nat.summers@aol.com'),
(29154, 'Grace', 'McEVer', 'grace.mcever@gmail.com'),
(1673, 'Nicole', 'Reed', 'nicole.reed@icloud.com'),
(43890, 'Julian', 'Casablancas', 'julian.casblancas@gmail.com');

INSERT INTO Performance
(Performance_ID, Artist_Artist_ID, Stage_Stage_ID, Performance_Date, Performance_Time) VALUES
(10, 101, 1, '2026-09-18', '20:00:00'),
(11, 102, 2, '2026-09-18', '18:30:00'),
(12, 103, 3, '2026-09-18', '17:00:00'),
(13, 104, 4, '2026-09-18', '16:00:00'),
(14, 105, 1, '2026-09-18', '21:30:00'),
(15, 201, 1, '2026-09-19', '21:00:00'),
(16, 202, 2, '2026-09-19', '19:00:00'),
(17, 203, 3, '2026-09-19', '20:00:00'),
(18, 204, 4, '2026-09-19', '17:00:00'),
(19, 205, 2, '2026-09-19', '18:00:00'),
(20, 301, 1, '2026-09-20', '21:00:00'),
(21, 302, 2, '2026-09-20', '19:30:00'),
(22, 303, 3, '2026-09-20', '18:00:00'),
(23, 304, 4, '2026-09-20', '17:00:00'),
(24, 305, 1, '2026-09-20', '16:00:00');

INSERT INTO Ticket
(Ticket_ID, Ticket_Type, Ticket_Price, Attendee_Attendee_ID, Performance_Performance_ID) VALUES
(501, 'General Admission', 150.00, 38472, 10),
(6028, 'VIP', 300.00, 12509, 15),
(73, 'General Admission', 150.00, 47281, 20),
(8145, 'Student', 100.00, 8036, 11),
(926, 'VIP', 300.00, 29154, 21),
(10372, 'General Admission', 150.00, 1673, 17),
(114, 'General Admission', 150.00, 43890, 24);

SELECT * FROM Artist;
SELECT * FROM Stage;
SELECT * FROM Attendee;
SELECT * FROM Performance;
SELECT * FROM Ticket;