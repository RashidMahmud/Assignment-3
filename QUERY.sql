
-- 1. CREATE USERS TABLE

CREATE TABLE Users (
    user_id int PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    role VARCHAR(50) CHECK (role IN ('Football Fan', 'Ticket Manager')) NOT NULL,
    phone_number VARCHAR(20),
    
);


-- 2. CREATE MATCHES TABLE

CREATE TABLE Matches (
    match_id INT PRIMARY KEY,
    fixture VARCHAR(100) NOT NULL,
    tournament_category VARCHAR(100) NOT NULL,
    base_ticket_price INT CHECK (base_ticket_price >= 0) NOT NULL,
    match_status VARCHAR(100) CHECK (match_status IN ('Available', 'Selling Fast', 'Sold Out', 'Postponed')) NOT NULL,
    
);


-- 3. CREATE BOOKINGS TABLE

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    match_id INT NOT NULL,
    seat_number VARCHAR(50),
    payment_status VARCHAR(50) CHECK (payment_status IN ('Pending', 'Confirmed', 'Cancelled','Refunded')),
    total_cost INT CHECK (total_cost >= 0) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id)
);

