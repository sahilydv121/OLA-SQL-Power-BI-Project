create database ola;
use ola;
DROP TABLE ola;
select * from ola;
-- 1. Retrieve all successful bookings:
create view successful_bookings AS
SELECT *
FROM ola
WHERE `Booking Status` = 'Success';

select*from successful_bookings;

-- 2. Find the average ride distance for each vehicle type:
create view ride_distance_for_each_vehicle As
SELECT `Vehicle Type`,
AVG(`Ride Distance`) AS avg_distance
FROM ola
GROUP BY `Vehicle Type`;

select * from ride_distance_for_each_vehicle;

-- Get the total number of cancelled rides by customers:
CREATE VIEW cancelled_rides_by_customers AS
    SELECT 
        COUNT(*)
    FROM
        ola
    WHERE
        `Booking Status` = 'Cancelled by Customer';
SELECT 
    *
FROM
    cancelled_rides_by_customers;
    
 -- 4. List the top 5 customers who booked the highest number of rides:
CREATE VIEW top_5_customers AS
    SELECT 
        `Customer ID`, COUNT(`Booking ID`) AS total_booking
    FROM
        ola
    GROUP BY `Customer ID`
    ORDER BY total_booking DESC
    LIMIT 5;
    
    SELECT 
    *
FROM
    top_5_customers;

 -- 5. Get the number of rides cancelled by drivers due to personal and car-related issues:
CREATE VIEW Rides_cancelled_by_Drivers_P_C_Issues AS
    SELECT 
        COUNT(*)
    FROM
        ola
    WHERE
        `Cancelled Rides by Driver` = 'personal and car-related issues';
    SELECT 
    *
FROM
    Rides_cancelled_by_Drivers_P_C_Issues;

-- 6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
CREATE VIEW Max_Min_Driver_Rating AS
    SELECT 
        MAX(`Driver Ratings`) AS max_rating,
        MIN(`Driver Ratings`) AS min_rating
    FROM
        ola
    WHERE
        `Vehicle Type` = 'Prime Sedan';
        
SELECT 
    *
FROM
    Max_Min_Driver_Rating;

-- 7. Retrieve all rides where payment was made using UPI:
CREATE VIEW UPI_Payment AS
    SELECT 
        *
    FROM
        bookings
    WHERE
        Payment_Method = 'UPI';
        
-- 8. Find the average customer rating per vehicle type:
create view AVG_Cust_Rating as
SELECT 
    `Vehicle Type`,
    AVG(`Customer Rating`) AS average_customer_rating
FROM
    ola
GROUP BY `Vehicle Type`;
SELECT 
    *
FROM
    AVG_Cust_Rating;
    
-- 9. Calculate the total booking value of rides completed successfully:
CREATE VIEW total_successful_ride_value AS
    SELECT 
        SUM(`Booking Value`) AS total_successful_ride_value
    FROM
        ola
    WHERE
        `Booking Status` = 'Success';   
SELECT 
    *
FROM
    total_successful_ride_value;
    
-- 10.List all incomplete rides along with the reason:
CREATE VIEW Incomplete_Rides_Reason AS
    SELECT 
        `Booking ID`, `Incomplete Rides Reason`
    FROM
        ola
    WHERE
        `Incomplete Rides` = '1';
SELECT 
    *
FROM
    Incomplete_Rides_Reason;        
    
        