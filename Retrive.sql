SECTION C

SELECT 
    b.booking_id,
    u.user_name,
    m.movie_name,
    t.theatre_name,
    s.show_time,
    GROUP_CONCAT(se.seat_number) AS seats_booked
FROM Booking b
JOIN User u ON b.user_id = u.user_id
JOIN Show s ON b.show_id = s.show_id
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id
JOIN Show_Seat ss ON ss.show_id = s.show_id
JOIN Seat se ON ss.seat_id = se.seat_id
WHERE 
    u.user_id = 1
    AND s.show_time BETWEEN '2026-01-01' AND '2026-01-31'
    AND ss.status = 'booked'
GROUP BY b.booking_id;


SELECT 
    m.movie_name,
    COUNT(b.booking_id) AS total_bookings
FROM Booking b
JOIN Show s ON b.show_id = s.show_id
JOIN Movie m ON s.movie_id = m.movie_id
GROUP BY m.movie_id, m.movie_name
ORDER BY total_bookings DESC
LIMIT 1;


SELECT 
    s.show_id,
    m.movie_name,
    s.show_time,
    COUNT(CASE WHEN ss.status = 'booked' THEN 1 END) AS booked_seats,
    COUNT(CASE WHEN ss.status = 'available' THEN 1 END) AS available_seats
FROM Show s
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id
JOIN Show_Seat ss ON ss.show_id = s.show_id
WHERE 
    t.theatre_id = 1
    AND DATE(s.show_time) = '2026-01-15'
GROUP BY s.show_id, m.movie_name, s.show_time;






INSERT INTO Booking (booking_id, user_id, show_id)
SELECT 1002, 2, 102
WHERE (
    SELECT COUNT(*) 
    FROM Show_Seat
    WHERE show_id = 102
      AND seat_id IN (1,2,3)
      AND status = 'available'
) = 3;


UPDATE Show_Seat
SET status = 'booked'
WHERE show_id = 102
  AND seat_id IN (1,2,3)
  AND status = 'available';


INSERT INTO Payment (payment_id, booking_id, payment_status, total_price)
SELECT 5002, 1002, 'SUCCESS', 750.00
WHERE EXISTS (
    SELECT 1 FROM Booking WHERE booking_id = 1002
);

COMMIT;
