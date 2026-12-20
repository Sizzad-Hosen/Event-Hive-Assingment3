-- Event-Hive Event Management · queries.sql
-- Database: PostgreSQL
-- Tables used: users, events, bookings

-- Query 1
-- Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest.
-- INNER JOIN across all three tables

SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM users AS u
INNER JOIN bookings AS b
    ON u.id = b.attendee_id
INNER JOIN events AS e
    ON b.event_id = e.id
ORDER BY b.id ASC;


-- Query 2
-- Events with no booking history
-- Find events that have never received a booking. An event with only cancelled bookings still has booking history
-- Use NOT EXISTS 


SELECT e.id AS event_id, e.title, e.category

FROM events AS e

WHERE NOT EXISTS (
    SELECT *
    FROM bookings AS b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;


-- Query 3 · Available tech events

SELECT e.id AS event_id,
       e.title,
       e.available_seats,
       e.price

FROM events AS e

WHERE e.category = 'tech'
  AND e.available_seats >= 1
   AND e.date >= '2027-02-01 09:00:00+06'
ORDER BY e.date ASC, e.id ASC;


-- Query 4 · Ticket sales and revenue

    SELECT b.event_id,e.title,

       COUNT(*) AS confirmed_bookings,
       SUM(b.tickets_booked) AS tickets_sold,
       SUM(b.total_price) AS revenue

FROM bookings AS b
INNER JOIN events AS e ON b.event_id = e.id
WHERE b.status = 'confirmed'
GROUP BY b.event_id, e.title
HAVING COUNT(*) > 2
ORDER BY revenue DESC, b.event_id ASC;