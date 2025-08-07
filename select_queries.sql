-- CUSTOMERS
INSERT INTO customers ( Name, Email, Phone, Gender, Age) VALUES
( 'Alice Smith', 'alice@example.com', '9876543210', 'Female', 28),
( 'Bob Johnson', 'bob@example.com', '9123456780', 'Male', 32),
( 'Charlie Brown', 'charlie@example.com', '9988776655', 'Male', 25),
( 'Diana Prince', 'diana@example.com', '9001122334', 'Female', 30);

-- THEATERS
INSERT INTO theaters ( Name, Location, TotalSeats, NoOfScreens, Email, Phone) VALUES
( 'PVR Cinemas', 'Hyderabad', 150, 3, 'contact@pvr.com', '0401234567'),
( 'INOX', 'Bangalore', 200, 4, 'support@inox.com', '0801234567');

-- MOVIES
INSERT INTO movies ( Title, Genre, Language, Duration, ReleaseDate, Description, Rating, TrailerURL) VALUES
('Inception', 'Sci-Fi', 'English', 148, '2010-07-16', 'Dream within a dream.', 8.8, 'https://youtu.be/YoHD9XEInc0'),
( '3 Idiots', 'Drama', 'Hindi', 170, '2009-12-25', 'A story of three friends.', 8.5, 'https://youtu.be/K0eDlFX9GMc'),
('The Matrix', 'Action', 'English', 136, '1999-03-31', 'Simulation reality thriller.', 8.7, 'https://youtu.be/vKQi3bBA1y8');

-- SHOWS
INSERT INTO shows ( ShowTime, ScreenNumber, TicketPrice, AvailableSeats) VALUES
( '2025-08-08 18:00:00', 1, 250.00, 50),
( '2025-08-08 21:00:00', 2, 200.00, 60),
('2025-08-09 17:00:00', 1, 220.00, 75);

-- BOOKINGS
INSERT INTO bookings ( BookingDate, NoOfSeats, TotalPrice, PaymentMethod, Status) VALUES
('2025-08-07 10:00:00', 2, 500.00, 'Card', 'Confirmed'),
( '2025-08-07 10:30:00', 1, 200.00, 'UPI', 'Confirmed'),
( '2025-08-07 11:00:00', 3, 660.00, 'Cash', 'Pending');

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
