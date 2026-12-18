USE hotel_easy;
-- Q1 bookings with guest and room (JOIN)
SELECT r.reservation_id, g.last_name, rm.room_number, r.check_in, r.check_out, r.status
FROM reservations r
JOIN guests g ON g.guest_id = r.guest_id
JOIN rooms rm ON rm.room_id = r.room_id
ORDER BY r.check_in;

-- Q2 free rooms for 20-23 Dec 2026 (rooms with no overlapping booking)
SELECT rm.room_number, t.name, t.price_per_night
FROM rooms rm
JOIN room_types t ON t.room_type_id = rm.room_type_id
WHERE rm.status = 'available' AND t.capacity >= 2
  AND rm.room_id NOT IN (
    SELECT room_id FROM reservations
    WHERE status <> 'cancelled'
      AND check_in < '2026-12-23' AND check_out > '2026-12-20');

-- Q3 money received per month (GROUP BY)
SELECT DATE_FORMAT(paid_at, '%Y-%m') AS month, COUNT(*) AS payments, SUM(amount) AS total
FROM payments GROUP BY month ORDER BY month;

-- Q4 room cost and amount paid per booking
SELECT r.reservation_id,
       DATEDIFF(r.check_out, r.check_in) * r.nightly_rate AS room_cost,
       IFNULL(SUM(p.amount), 0) AS paid
FROM reservations r
LEFT JOIN payments p ON p.reservation_id = r.reservation_id
WHERE r.status <> 'cancelled'
GROUP BY r.reservation_id, r.check_in, r.check_out, r.nightly_rate;

-- Q5 guests with more than one booking (HAVING)
SELECT g.first_name, g.last_name, COUNT(*) AS bookings
FROM guests g JOIN reservations r ON r.guest_id = g.guest_id
WHERE r.status <> 'cancelled'
GROUP BY g.guest_id, g.first_name, g.last_name
HAVING COUNT(*) > 1;

-- Q6 guests who never booked (subquery)
SELECT first_name, last_name FROM guests
WHERE guest_id NOT IN (SELECT guest_id FROM reservations);

-- Q7 INSERT a booking
INSERT INTO reservations (guest_id,room_id,staff_id,check_in,check_out,num_guests,nightly_rate)
VALUES (6, 3, 1, '2026-12-28', '2026-12-30', 2, 110);

-- Q8 UPDATE: extend booking 5 by one night
UPDATE reservations SET check_out = '2026-12-13' WHERE reservation_id = 5;

-- Q9 DELETE the cancelled booking
DELETE FROM reservations WHERE reservation_id = 7;
SELECT reservation_id, status FROM reservations;
