-- 1. List all customers
SELECT * FROM customers;

-- 2. List all movies released after 2010
SELECT * FROM movies WHERE ReleaseDate > '2010-01-01';

-- 3. Show details of all upcoming shows
SELECT * FROM shows WHERE ShowTime > CURRENT_TIMESTAMP;

-- 4. Get booking details for a specific customer
SELECT * FROM bookings WHERE CustomerID = 1;

-- 5. Get movie titles and their showtimes
SELECT m.Title, s.ShowTime
FROM shows s
JOIN movies m ON s.MovieID = m.MovieID;

-- 6. List customers and the movies they booked
SELECT c.Name, m.Title, b.NoOfSeats
FROM bookings b
JOIN customers c ON b.CustomerID = c.CustomerID
JOIN shows s ON b.ShowID = s.ShowID
JOIN movies m ON s.MovieID = m.MovieID;

-- 7. Count how many bookings are made for each movie
SELECT m.Title, COUNT(b.BookingID) AS TotalBookings
FROM bookings b
JOIN shows s ON b.ShowID = s.ShowID
JOIN movies m ON s.MovieID = m.MovieID
GROUP BY m.MovieID;

-- 8. List all theaters and the shows they are hosting
SELECT t.Name AS TheaterName, m.Title AS Movie, s.ShowTime
FROM shows s
JOIN theaters t ON s.TheaterID = t.TheaterID
JOIN movies m ON s.MovieID = m.MovieID;

-- 9. Find total revenue per movie
SELECT m.Title, SUM(b.TotalPrice) AS Revenue
FROM bookings b
JOIN shows s ON b.ShowID = s.ShowID
JOIN movies m ON s.MovieID = m.MovieID
GROUP BY m.MovieID;

-- 10. Get all confirmed bookings
SELECT * FROM bookings WHERE Status = 'Confirmed';
