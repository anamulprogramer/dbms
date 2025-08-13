-- Create Database
CREATE DATABASE db_event_Anamul;
USE db_event_Anamul;

-- Create Tables
CREATE TABLE tbl_member (
    memberID INT PRIMARY KEY,
    mb_name VARCHAR(50),
    mb_dob DATE,
    mb_mobile VARCHAR(15),
    mb_category VARCHAR(20)
);

CREATE TABLE tbl_event (
    eventID INT PRIMARY KEY,
    ev_name VARCHAR(50),
    ev_session VARCHAR(20),
    ev_type ENUM('sports', 'cultural', 'social')
);

CREATE TABLE tbl_participant (
    participantID INT PRIMARY KEY,
    pt_date DATE,
    pt_description VARCHAR(100),
    memberID INT,
    eventID INT,
    CONSTRAINT fk_member FOREIGN KEY (memberID) REFERENCES tbl_member(memberID),
    CONSTRAINT fk_event FOREIGN KEY (eventID) REFERENCES tbl_event(eventID)
);

-- Insert Data
INSERT INTO tbl_member VALUES
(1, 'Rahim', '1995-03-12', '01611111111', 'silver'),
(2, 'Karim', '1992-07-25', '01612222222', 'gold'),
(3, 'Hasan', '1998-01-10', '01613333333', 'silver'),
(4, 'Rafiq', '1990-05-15', '01614444444', 'gold'),
(5, 'Imran', '1993-08-30', '01615555555', 'silver');

INSERT INTO tbl_event VALUES
(101, 'Football', 'Morning', 'sports'),
(102, 'Music Fest', 'Evening', 'cultural'),
(103, 'Debate', 'Afternoon', 'social'),
(104, 'Cricket', 'Morning', 'sports'),
(105, 'Drama', 'Evening', 'cultural');

INSERT INTO tbl_participant VALUES
(201, '2024-01-01', 'Participated in football', 1, 101),
(202, '2024-01-05', 'Attended music fest', 2, 102),
(203, '2024-02-10', 'Debate competition', 3, 103),
(204, '2024-02-15', 'Cricket tournament', 4, 104),
(205, '2024-03-01', 'Drama performance', 5, 105);

-- Update member category
UPDATE tbl_member
SET mb_category = 'gold'
WHERE mb_category = 'silver' AND mb_mobile = '01611117227';

-- Delete participations before 2020-01-01
DELETE FROM tbl_participant
WHERE pt_date < '2020-01-01';

-- Create view
CREATE VIEW vw_total_member_by_avg AS
SELECT mb_category, COUNT(memberID) AS total_members
FROM tbl_member
GROUP BY mb_category;
