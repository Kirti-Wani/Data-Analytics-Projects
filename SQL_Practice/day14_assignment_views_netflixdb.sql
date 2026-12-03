USE NetflixDB;
-- user details along with the movies they have watched

CREATE VIEW User_Watch_History AS
SELECT
    u.User_ID,
    u.User_Name,
    u.Country,
    m.Movie_ID,
    m.Movie_Name,
    m.Genre,
    wh.Watch_Date,
    wh.Watch_Duration,
    wh.Watch_Status
FROM Users AS u
INNER JOIN Watch_History AS wh
ON u.User_ID = wh.User_ID
INNER JOIN Movies AS m
ON wh.Movie_ID = m.Movie_ID;

SELECT * FROM User_Watch_History;

-- all movies along with the users who watched them

CREATE VIEW Movie_Watch_Details AS
SELECT
    m.Movie_ID,
    m.Movie_Name,
    m.Genre,
    m.Language,
    m.Duration,
    m.Rating,
    wh.User_ID,
    u.User_Name,
    wh.Watch_Date,
    wh.Watch_Status
FROM Movies AS m
LEFT JOIN Watch_History AS wh
ON m.Movie_ID = wh.Movie_ID
LEFT JOIN Users AS u
ON wh.User_ID = u.User_ID;

SELECT * FROM Movie_Watch_Details;

-- only users who have subscribed to the Premium plan

CREATE VIEW Premium_Users AS
SELECT
    User_ID,
    User_Name,
    Email,
    Phone,
    Country,
    Subscription_Plan,
    Registration_Date
FROM Users
WHERE Subscription_Plan = 'Premium';

SELECT * FROM Premium_Users;

