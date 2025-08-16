CS6.302 – Software System Development
LAB - 2

Submitted by: Sukhraj Singh, 2025202009

The repository containing this SQL assignment consists of 6 files in total including this README.txt.
rest are sql files which contains the stored procedures implemented as per the assignment guidelines. 
Each procedure corresponds to a particular question:

Q1 – AddSubscriberIfNotExists:
    This procedure checks if a subscriber already exists, and if not, inserts a new subscriber into the Subscribers table with a unique ID and current date.

Q2 – AddShowWithGenreIfNotExists: 
    This procedure ensures a show and its genre are added only if they do not already exist, maintaining referential integrity between the Shows and Genres tables.

Q3 – RecordWatchHistoryIfValid: 
    This procedure inserts watch history for a subscriber only if both subscriber and show exist, avoiding invalid foreign key references.

Q4 – PrintSubscriberWatchHistory: 
    This procedure takes a SubscriberID as input and prints the complete watch history of that particular subscriber, including show titles and watch time.

Q5 – PrintAllSubscribersWatchHistory: 
    This procedure iterates through all subscribers using a cursor, collects their watch histories into a temporary table, and finally displays the complete watch history of all subscribers together.


# Instructions to Execute

The following steps will run the stored procedures for Lab – 2.
Please use MySQL Workbench as instructed.

Step 1: Load Tables and Sample Data
Run the provided table creation and data insertion script first:

-- Create Tables
CREATE TABLE Shows (
    ShowID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    ReleaseYear INT
);

CREATE TABLE Subscribers (
    SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(100),
    SubscriptionDate DATE
);

CREATE TABLE WatchHistory (
    HistoryID INT PRIMARY KEY,
    ShowID INT,
    SubscriberID INT,
    WatchTime INT,
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID),
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID)
);

-- Insert Sample Data
INSERT INTO Shows (ShowID, Title, Genre, ReleaseYear) VALUES
(1, 'Stranger Things', 'Sci-Fi', 2016),
(2, 'The Crown', 'Drama', 2016),
(3, 'The Witcher', 'Fantasy', 2019);

INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES
(1, 'Emily Clark', '2023-01-10'),
(2, 'Chris Adams', '2023-02-15'),
(3, 'Jordan Smith', '2023-03-05');

INSERT INTO WatchHistory (HistoryID, SubscriberID, ShowID, WatchTime) VALUES
(1, 1, 1, 100),
(2, 1, 2, 10),
(3, 2, 1, 20),
(4, 2, 2, 40),
(5, 2, 3, 10),
(6, 3, 2, 10),
(7, 3, 1, 10);


# Step 2: Execute Stored Procedures

Each SQL file corresponds to one question.

Q1 (q1.sql):
Creates ListAllSubscribers() which uses a cursor to print subscriber names.
Query:

CALL ListAllSubscribers();


Q2 (q2.sql):
Creates GetWatchHistoryBySubscriber(IN sub_id INT) which returns shows watched by a given subscriber along with watch time.
Query (Example for SubscriberID = 1):

CALL GetWatchHistoryBySubscriber(1); 


Q3 (q3.sql):
Creates AddSubscriberIfNotExists(IN subName VARCHAR(100)) which adds a new subscriber only if they don’t already exist.
Query:

CALL AddSubscriberIfNotExists('Daisy');


Q4 (q4.sql):
Creates SendWatchTimeReport() which internally calls GetWatchHistoryBySubscriber() for all subscribers who have watched something.
Query:

CALL SendWatchTimeReport();


Q5 (q5.sql):
Creates PrintAllSubscribersWatchHistory() which uses a cursor to loop through each subscriber and calls their watch history.
Query:

CALL PrintAllSubscribersWatchHistory();


Repository Link

https://github.com/sukhraj01/SSD-LAB2