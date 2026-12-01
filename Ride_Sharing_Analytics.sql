SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM information_schema.tables
WHERE TABLE_SCHEMA = 'sameer_project';

USE sameer_project;

SELECT 'Rides' AS Table_Name, COUNT(*) AS Total
FROM rides_cleaned

UNION ALL

SELECT 'Drivers', COUNT(*) FROM drivers

UNION ALL

SELECT 'Users', COUNT(*) FROM users

UNION ALL

SELECT 'Payments', COUNT(*) FROM payments

UNION ALL

SELECT 'SupportTickets', COUNT(*) FROM supporttickets;

SHOW COLUMNS FROM users;

SHOW COLUMNS FROM supporttickets;

ALTER TABLE users
RENAME COLUMN `ï»¿UserID` TO UserID;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT UserID) AS Unique_Users
FROM users;

SHOW COLUMNS FROM supporttickets;

ALTER TABLE supporttickets
RENAME COLUMN `ï»¿TicketID` TO TicketID;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT TicketID) AS Unique_Tickets
FROM supporttickets;

SELECT
    TicketID,
    COUNT(*) AS Duplicate_Count
FROM supporttickets
GROUP BY TicketID
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

SELECT *
FROM supporttickets
WHERE TicketID = (
    SELECT TicketID
    FROM supporttickets
    GROUP BY TicketID
    HAVING COUNT(*) > 1
    LIMIT 1
);

SELECT *
FROM supporttickets
WHERE TicketID = (
    SELECT TicketID
    FROM supporttickets
    GROUP BY TicketID
    HAVING COUNT(*) > 1
    LIMIT 1
)
LIMIT 10;

SELECT *
FROM supporttickets
WHERE TicketID = (
    SELECT TicketID
    FROM supporttickets
    GROUP BY TicketID
    HAVING COUNT(*) > 1
    LIMIT 1
)
LIMIT 10;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(TicketID IS NULL) AS Null_TicketID,
    SUM(TRIM(TicketID) = '') AS Blank_TicketID
FROM supporttickets;

SELECT *
FROM supporttickets
WHERE TRIM(TicketID) = ''
LIMIT 10;

SELECT COUNT(*) AS Completely_Blank_Rows
FROM supporttickets
WHERE
    (TicketID IS NULL OR TRIM(TicketID) = '')
    AND (UserID IS NULL OR TRIM(UserID) = '')
    AND (RideID IS NULL OR TRIM(RideID) = '')
    AND (IssueType IS NULL OR TRIM(IssueType) = '')
    AND (OpenDate IS NULL OR TRIM(OpenDate) = '')
    AND (CloseDate IS NULL OR TRIM(CloseDate) = '')
    AND (Status IS NULL OR TRIM(Status) = '')
    AND (Column1 IS NULL OR TRIM(Column1) = '')
    AND (Column2 IS NULL OR TRIM(Column2) = '');
    
    CREATE TABLE supporttickets_backup AS
SELECT *
FROM supporttickets;

SELECT COUNT(*) AS Backup_Records
FROM supporttickets_backup;

DELETE FROM supporttickets
WHERE
    (TicketID IS NULL OR TRIM(TicketID) = '')
    AND (UserID IS NULL OR TRIM(UserID) = '')
    AND (RideID IS NULL OR TRIM(RideID) = '')
    AND (IssueType IS NULL OR TRIM(IssueType) = '')
    AND (OpenDate IS NULL OR TRIM(OpenDate) = '')
    AND (CloseDate IS NULL OR TRIM(CloseDate) = '')
    AND (Status IS NULL OR TRIM(Status) = '')
    AND (Column1 IS NULL OR TRIM(Column1) = '')
    AND (Column2 IS NULL OR TRIM(Column2) = '');
    
    DELETE FROM supporttickets
WHERE TicketID = ''
AND UserID = ''
AND RideID = ''
AND IssueType = ''
AND OpenDate = ''
AND CloseDate = ''
AND Status = ''
AND Column1 = ''
AND Column2 = '';

SHOW KEYS FROM supporttickets;

DELETE FROM supporttickets
WHERE
    (TicketID IS NULL OR TRIM(TicketID) = '')
    AND (UserID IS NULL OR TRIM(UserID) = '')
    AND (RideID IS NULL OR TRIM(RideID) = '')
    AND (IssueType IS NULL OR TRIM(IssueType) = '')
    AND (OpenDate IS NULL OR TRIM(OpenDate) = '')
    AND (CloseDate IS NULL OR TRIM(CloseDate) = '')
    AND (Status IS NULL OR TRIM(Status) = '')
    AND (Column1 IS NULL OR TRIM(Column1) = '')
    AND (Column2 IS NULL OR TRIM(Column2) = '')
LIMIT 759;

SELECT COUNT(*) AS Total_Records
FROM supporttickets;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT TicketID) AS Unique_Tickets
FROM supporttickets;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(Column1 IS NOT NULL AND TRIM(Column1) <> '') AS Column1_Data,
    SUM(Column2 IS NOT NULL AND TRIM(Column2) <> '') AS Column2_Data
FROM supporttickets;

SELECT
    TicketID,
    Column1,
    Column2
FROM supporttickets
LIMIT 10;

SELECT
    Column1,
    COUNT(*) AS Total
FROM supporttickets
GROUP BY Column1;

SELECT
    Column2,
    COUNT(*) AS Total
FROM supporttickets
GROUP BY Column2;

SELECT
    Column2,
    COUNT(*) AS Total
FROM supporttickets
GROUP BY Column2;

SELECT *
FROM supporttickets
LIMIT 5;

SELECT
    COUNT(*) AS Total_Tickets,
    SUM(u.UserID IS NOT NULL) AS Matched,
    SUM(u.UserID IS NULL) AS Not_Found
FROM supporttickets s
LEFT JOIN users u
ON s.UserID = u.UserID;

SELECT
    COUNT(*) AS Total_Tickets,
    SUM(r.RideID IS NOT NULL) AS Matched,
    SUM(r.RideID IS NULL) AS Not_Found
FROM supporttickets s
LEFT JOIN rides_cleaned r
ON s.RideID = r.RideID;

ALTER TABLE supporttickets
RENAME COLUMN Column1 TO UserID_Match;

ALTER TABLE supporttickets
RENAME COLUMN Column2 TO RideID_Match;

DESCRIBE supporttickets;
SHOW COLUMNS FROM supporttickets;

SELECT 'Rides' AS Table_Name, COUNT(*) AS Total_Records
FROM rides_cleaned

UNION ALL

SELECT 'Drivers', COUNT(*)
FROM drivers

UNION ALL

SELECT 'Users', COUNT(*)
FROM users

UNION ALL

SELECT 'Payments', COUNT(*)
FROM payments

UNION ALL

SELECT 'SupportTickets', COUNT(*)
FROM supporttickets;

SELECT
    COUNT(*) AS Total_Records,
    SUM(UserID IS NULL) AS Null_UserID,
    SUM(TRIM(UserID) = '') AS Blank_UserID,
    COUNT(DISTINCT UserID) AS Unique_UserID
FROM users;

USE sameer_project;

SELECT *
FROM rides_cleaned
LIMIT 10;

SELECT COUNT(*) AS Total_Rides
FROM rides_cleaned;

SELECT
    Vehicle_Type,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY Vehicle_Type
ORDER BY Total_Rides DESC;

SELECT
    City,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY City
ORDER BY Total_Rides DESC;

SELECT
    Pickup_Location,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY Pickup_Location
ORDER BY Total_Rides DESC;

DESCRIBE rides_cleaned;

SELECT
    Start_Location,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY Start_Location
ORDER BY Total_Rides DESC;

SELECT
    End_Location,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY End_Location
ORDER BY Total_Rides DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY PaymentMethod
ORDER BY Total_Rides DESC;

SELECT
    Status,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY Status
ORDER BY Total_Rides DESC;

SELECT
    Ride_Month,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
GROUP BY Ride_Month
ORDER BY Total_Rides DESC;

SELECT COUNT(*) AS January_Rides
FROM rides_cleaned
WHERE MONTH(STR_TO_DATE(RideDate, '%Y-%m-%d')) = 1;

SELECT
    ROUND(AVG(Distance_km), 2) AS Average_Distance_KM
FROM rides_cleaned;

SELECT
    ROUND(AVG(Duration_min), 2) AS Average_Duration_Min
FROM rides_cleaned;

SELECT
    ROUND(SUM(Total_Revenue), 2) AS Total_Revenue
FROM rides_cleaned
WHERE Status = 'Completed';

SELECT
    ROUND(AVG(Total_Revenue), 2) AS Average_Revenue_Per_Ride
FROM rides_cleaned
WHERE Status = 'Completed';

SELECT
    Vehicle_Type,
    ROUND(SUM(Total_Revenue), 2) AS Total_Revenue
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY Vehicle_Type
ORDER BY Total_Revenue DESC;

SELECT
    PaymentMethod,
    ROUND(SUM(Total_Revenue), 2) AS Total_Revenue
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY PaymentMethod
ORDER BY Total_Revenue DESC;

SELECT
    DriverID,
    Driver_Name,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY DriverID, Driver_Name
ORDER BY Total_Rides DESC
LIMIT 10;

SELECT
    DriverID,
    Driver_Name,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY DriverID, Driver_Name
ORDER BY Average_Rating DESC
LIMIT 10;

SELECT
    Rating_Category,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY Rating_Category
ORDER BY Total_Rides DESC;

SELECT
    UserID,
    COUNT(*) AS Total_Rides
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY UserID
ORDER BY Total_Rides DESC
LIMIT 10;
SELECT
    Vehicle_Type,
    ROUND(AVG(Fare), 2) AS Average_Fare
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY Vehicle_Type
ORDER BY Average_Fare DESC;

SELECT
    Vehicle_Type,
    COUNT(*) AS Cancelled_Rides
FROM rides_cleaned
WHERE Status = 'Cancelled'
GROUP BY Vehicle_Type
ORDER BY Cancelled_Rides DESC;

SELECT
    DriverID,
    Driver_Name,
    COUNT(*) AS Total_Rides,
    ROUND(SUM(Total_Revenue), 2) AS Total_Revenue,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM rides_cleaned
WHERE Status = 'Completed'
GROUP BY DriverID, Driver_Name
ORDER BY Total_Revenue DESC
LIMIT 10;