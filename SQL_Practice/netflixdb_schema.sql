CREATE DATABASE NetflixDB;

USE NetflixDB;

CREATE TABLE Users
(
    User_ID INT PRIMARY KEY AUTO_INCREMENT,
    User_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Country VARCHAR(50),
    Subscription_Plan VARCHAR(30),
    Registration_Date DATE
);

CREATE TABLE Movies
(
    Movie_ID INT PRIMARY KEY AUTO_INCREMENT,
    Movie_Name VARCHAR(150) NOT NULL,
    Release_Year INT,
    Genre VARCHAR(50),
    Language VARCHAR(50),
    Duration INT,
    Rating DECIMAL(3,1)
);

CREATE TABLE Categories
(
    Category_ID INT PRIMARY KEY AUTO_INCREMENT,
    Category_Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255)
);

CREATE TABLE Watch_History
(
    Watch_ID INT PRIMARY KEY AUTO_INCREMENT,
    User_ID INT,
    Movie_ID INT,
    Watch_Date DATE,
    Watch_Duration INT,
    Watch_Status VARCHAR(30),

    FOREIGN KEY (User_ID)
    REFERENCES Users(User_ID),

    FOREIGN KEY (Movie_ID)
    REFERENCES Movies(Movie_ID)
);

SHOW TABLES;

DESC Users;

DESC Movies;

DESC Categories;

DESC Watch_History;

INSERT INTO Users
(User_Name, Email, Phone, Country, Subscription_Plan, Registration_Date)
VALUES
('Rahul Sharma','rahul@gmail.com','9876543210','India','Premium','2026-01-10'),
('Priya Patil','priya@gmail.com','9876543211','India','Standard','2026-01-12'),
('Amit Verma',NULL,'9876543212','India','Basic','2026-01-15'),
('Sneha Joshi','sneha@gmail.com',NULL,'India','Premium','2026-01-18'),
('Rohit More','rohit@gmail.com','9876543214',NULL,'Standard','2026-01-20'),
('Neha Kulkarni','neha@gmail.com','9876543215','India','Basic','2026-01-22'),
('Akash Patil',NULL,NULL,'India','Premium','2026-01-25'),
('Pooja Shinde','pooja@gmail.com','9876543217','USA',NULL,'2026-01-28'),
('Vikas Pawar','vikas@gmail.com','9876543218','India','Standard',NULL),
('Anjali Deshmukh','anjali@gmail.com',NULL,'UK','Premium','2026-02-01'),
('Karan Mehta','karan@gmail.com','9876543220','India','Basic','2026-02-03'),
('Riya Shah',NULL,'9876543221','Canada','Standard','2026-02-05'),
('Sagar Jadhav','sagar@gmail.com','9876543222','India','Premium','2026-02-07'),
('Kavita More','kavita@gmail.com','9876543223','India','Basic','2026-02-09'),
('Nikhil Pawar','nikhil@gmail.com',NULL,'Australia','Standard','2026-02-11'),
('Aarti Kulkarni','aarti@gmail.com','9876543225','India','Premium','2026-02-13'),
('Omkar Shinde',NULL,'9876543226','USA','Basic','2026-02-15'),
('Snehal Patil','snehal@gmail.com','9876543227',NULL,'Standard','2026-02-17'),
('Varun Joshi','varun@gmail.com','9876543228','UK','Premium','2026-02-19'),
('Meera Desai','meera@gmail.com','9876543229','India','Basic',NULL);

INSERT INTO Categories
(Category_Name, Description)
VALUES
('Action','Action-packed movies'),
('Comedy','Comedy and humorous movies'),
('Drama','Emotional and dramatic movies'),
('Horror','Horror and thriller movies'),
('Romance','Romantic movies and stories'),
('Sci-Fi','Science fiction movies'),
('Adventure','Adventure-based movies'),
('Thriller','Suspense and thriller movies'),
('Documentary','Real-life documentaries'),
('Animation','Animated movies'),
('Crime','Crime-based movies'),
('Fantasy','Fantasy and magical movies'),
('Mystery','Mystery and detective movies'),
('Historical','Historical movies'),
('Musical','Music-based movies'),
('War','War and military movies'),
('Family','Family entertainment movies'),
('Sports','Sports-based movies'),
('Biography','Biographical movies'),
('Short Films',NULL);

INSERT INTO Movies
(Movie_Name, Release_Year, Genre, Language, Duration, Rating)
VALUES
('Inception',2010,'Sci-Fi','English',148,8.8),
('Interstellar',2014,'Sci-Fi','English',169,8.7),
('The Dark Knight',2008,'Action','English',152,9.0),
('Titanic',1997,'Romance','English',195,7.9),
('3 Idiots',2009,'Comedy','Hindi',170,8.4),
('Dangal',2016,'Sports','Hindi',161,8.3),
('Drishyam',2015,'Thriller','Hindi',163,8.2),
('Jawan',2023,'Action','Hindi',169,7.0),
('Pathaan',2023,'Action','Hindi',146,5.9),
('RRR',2022,'Action','Telugu',187,7.8),
('Avatar',2009,'Fantasy','English',162,7.9),
('Joker',2019,'Drama','English',122,8.4),
('The Conjuring',2013,'Horror','English',112,7.5),
('Frozen',2013,'Animation','English',102,7.4),
('The Lion King',1994,'Animation','English',88,8.5),
('Shershaah',2021,'Biography','Hindi',135,8.3),
('KGF Chapter 2',2022,'Action','Kannada',168,8.2),
('Zindagi Na Milegi Dobara',2011,'Drama','Hindi',153,8.2),
('Extraction',2020,'Action','English',116,6.8),
('The Irishman',2019,NULL,'English',209,NULL);

INSERT INTO Watch_History
(User_ID, Movie_ID, Watch_Date, Watch_Duration, Watch_Status)
VALUES
(1,5,'2026-02-01',170,'Completed'),
(1,3,'2026-02-02',152,'Completed'),
(2,1,'2026-02-03',148,'Completed'),
(2,10,'2026-02-04',100,'In Progress'),
(3,5,'2026-02-05',120,'In Progress'),
(3,7,'2026-02-06',163,'Completed'),
(4,2,'2026-02-07',169,'Completed'),
(4,8,'2026-02-08',90,'In Progress'),
(5,4,'2026-02-09',195,'Completed'),
(5,11,'2026-02-10',80,'In Progress'),
(6,6,'2026-02-11',161,'Completed'),
(6,12,'2026-02-12',122,'Completed'),
(7,9,'2026-02-13',146,'Completed'),
(7,13,'2026-02-14',112,'Completed'),
(8,14,'2026-02-15',102,'Completed'),
(9,15,'2026-02-16',88,'Completed'),
(10,16,'2026-02-17',135,'Completed'),
(11,17,'2026-02-18',100,'In Progress'),
(1,18,'2026-02-19',NULL,NULL),
(2,20,'2026-02-20',100,'In Progress');

SELECT * FROM Users;

SELECT * FROM Categories;

SELECT * FROM Movies;

SELECT * FROM Watch_History;




