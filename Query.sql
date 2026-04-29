
SECTION B

B2:

CREATE TABLE User (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    user_email VARCHAR(100) UNIQUE
);


CREATE TABLE Movie (
    movie_id INT PRIMARY KEY,
    movie_name VARCHAR(150)
);


CREATE TABLE Language (
    language_id INT PRIMARY KEY,
    language_name VARCHAR(50)
);

-- 4. Genre
CREATE TABLE Genre (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50)
);


CREATE TABLE Movie_Language (
    movie_id INT,
    language_id INT,
    PRIMARY KEY (movie_id, language_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (language_id) REFERENCES Language(language_id)
);


CREATE TABLE Movie_Genre (
    movie_id INT,
    genre_id INT,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);


CREATE TABLE City (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(100)
);


CREATE TABLE Theatre (
    theatre_id INT PRIMARY KEY,
    theatre_name VARCHAR(150),
    city_id INT,
    location VARCHAR(150),
    FOREIGN KEY (city_id) REFERENCES City(city_id)
);


CREATE TABLE Screen (
    screen_id INT PRIMARY KEY,
    theatre_id INT,
    screen_name VARCHAR(50),
    FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)
);


CREATE TABLE Seat (
    seat_id INT PRIMARY KEY,
    screen_id INT,
    seat_number VARCHAR(10),
    seat_type VARCHAR(50),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);


CREATE TABLE Show (
    show_id INT PRIMARY KEY,
    movie_id INT,
    screen_id INT,
    show_time TIMESTAMP,
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);


CREATE TABLE Booking (
    booking_id INT PRIMARY KEY,
    user_id INT,
    show_id INT,
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (show_id) REFERENCES Show(show_id)
);


CREATE TABLE Show_Seat (
    show_seat_id INT PRIMARY KEY,
    show_id INT,
    seat_id INT,
    status VARCHAR(20),
    price DECIMAL(10,2),
    FOREIGN KEY (show_id) REFERENCES Show(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id)
);


CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    payment_status VARCHAR(20),
    total_price DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);


INSERT INTO User VALUES
(1, 'John', 'john@gmail.com'),
(2, 'Alice', 'alice@gmail.com'),
(3, 'Bob', 'bob@gmail.com'),
(4, 'David', 'david@gmail.com'),
(5, 'Emma', 'emma@gmail.com');

INSERT INTO Movie VALUES
(1, 'Inception'),
(2, 'Avatar'),
(3, 'Titanic'),
(4, 'Interstellar'),
(5, 'Joker');

INSERT INTO Language VALUES
(1, 'English'),
(2, 'Hindi'),
(3, 'Tamil'),
(4, 'Telugu'),
(5, 'Kannada');

INSERT INTO Genre VALUES
(1, 'Sci-Fi'),
(2, 'Drama'),
(3, 'Action'),
(4, 'Romance'),
(5, 'Thriller');

INSERT INTO Movie_Language VALUES
(1,1),
(2,1),
(3,1),
(4,1),
(5,1);

INSERT INTO City VALUES
(1, 'Bangalore'),
(2, 'Mumbai'),
(3, 'Delhi'),
(4, 'Chennai'),
(5, 'Hyderabad');

INSERT INTO Theatre VALUES
(1, 'PVR Orion', 1, 'Malleshwaram'),
(2, 'INOX', 2, 'Andheri'),
(3, 'Cinepolis', 3, 'Saket'),
(4, 'SPI Cinemas', 4, 'T Nagar'),
(5, 'AMB Cinemas', 5, 'Gachibowli');

INSERT INTO Screen VALUES
(1, 1, 'Screen 1'),
(2, 1, 'Screen 2'),
(3, 2, 'Screen 1'),
(4, 3, 'Screen 1'),
(5, 4, 'Screen 1');

INSERT INTO Seat VALUES
(1, 1, 'A1', 'Regular'),
(2, 1, 'A2', 'Regular'),
(3, 2, 'B1', 'Premium'),
(4, 3, 'C1', 'VIP'),
(5, 4, 'D1', 'Regular');

INSERT INTO Show VALUES
(1, 1, 1, '2026-01-15 10:00:00'),
(2, 2, 2, '2026-01-15 14:00:00'),
(3, 3, 3, '2026-01-15 18:00:00'),
(4, 4, 4, '2026-01-16 12:00:00'),
(5, 5, 5, '2026-01-16 20:00:00');

INSERT INTO Booking VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 1, 1),
(7, 2, 1);

INSERT INTO Show_Seat VALUES
(1, 1, 1, 'booked', 200.00),
(2, 1, 2, 'available', 200.00),
(3, 2, 3, 'booked', 300.00),
(4, 3, 4, 'available', 400.00),
(5, 4, 5, 'booked', 250.00);

INSERT INTO Payment VALUES
(1, 1, 'SUCCESS', 200.00),
(2, 2, 'SUCCESS', 300.00),
(3, 3, 'FAILED', 400.00),
(4, 4, 'SUCCESS', 250.00),
(5, 5, 'PENDING', 150.00);


Update During Development:



CREATE TABLE Booking (
    booking_id INT PRIMARY KEY,
    show_id INT,
    FOREIGN KEY (show_id) REFERENCES Show(show_id)
);

CREATE TABLE Booking_User_Seat (
    booking_user_seat_id INT PRIMARY KEY,
    booking_id INT,
    user_id INT,
    seat_id INT,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id)
);

