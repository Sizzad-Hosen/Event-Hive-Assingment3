# EventHive — Database Design & SQL Queries

**Batch 8 · Assignment 3 (B8A3) · PostgreSQL**

## Project Overview

EventHive is a relational database project for managing users, events, and ticket bookings. It models event organization, attendance, booking history, seat availability, and revenue reporting using PostgreSQL.

## Entity Relationship Diagram (ERD)

[View my EventHive ERD on DrawSQL](https://drawsql.app/teams/md-sizzad/diagrams/event-hive-erd)

## Database Schema

| Table | Fields |
|---|---|
| `users` | id, name, email, password, role, created_at, updated_at |
| `events` | id, title, description, category, date, location, total_seats, available_seats, price, organizer_id, created_at, updated_at |
| `bookings` | id, event_id, attendee_id, tickets_booked, total_price, status, created_at, updated_at |

### Relationships

| Parent | Child | Cardinality | Foreign key |
|---|---|---|---|
| users | events | 1:N | events.organizer_id |
| users | bookings | 1:N | bookings.attendee_id |
| events | bookings | 1:N | bookings.event_id |

Users and events have a many-to-many attendance relationship through the bookings table. Event organization is a separate relationship.

## Business Rules

The assignment specifies the following design requirements:

- Every table has a primary key named `id` and creation and update timestamps.
- User emails must be unique, passwords must be hashed, and roles must be attendee or organizer.
- Each event belongs to one organizer; organizers cannot book their own events.
- Event capacity must be positive, and available seats must remain between zero and total capacity.
- Ticket prices must be non-negative and stored with two decimal places.
- A booking must reserve at least one ticket and have either confirmed or cancelled status.
- Confirmed bookings reduce available seats; cancellations restore seats without deleting booking history.
- Booking totals preserve the ticket price at the time of booking.
- Cancelled bookings are excluded from ticket sales and revenue reports.
- All required fields must be non-null, and updated_at must refresh when rows change.

## SQL Queries

The four reports are intended to be submitted in `queries.sql`.

| Query | Description | SQL concepts |
|---|---|---|
| 1 | Booking history, including cancelled bookings, ordered by booking ID | INNER JOIN, ORDER BY |
| 2 | Events that have never received a booking | NOT EXISTS, ORDER BY |
| 3 | Tech events with available seats starting on or after 1 February 2027 at 09:00 Dhaka time | WHERE, AND, ORDER BY |
| 4 | Confirmed booking counts, tickets sold, and revenue for events with more than two confirmed bookings | WHERE, GROUP BY, HAVING, COUNT, SUM |

Query 4 groups events by ID and title to keep events with identical titles separate. Revenue is sorted in descending order, with event ID ascending as the tie-breaker.

## Technologies Used

- PostgreSQL
- SQL
- DrawSQL
- Git and GitHub

## How to Run

1. Clone or download this repository.
2. Create a fresh PostgreSQL database named `eventhive`.
3. Create the tables and constraints according to the ERD.
4. Insert the assignment sample data.
5. Execute `queries.sql` in PostgreSQL or pgAdmin and compare the results with the official expected outputs.

Using psql after the schema and sample data have been loaded:

```bash
psql -d eventhive -f queries.sql
```

## Viva Video

**Video link:** [Add your viva video URL here]

Topics covered:

1. Primary keys
2. Foreign keys
3. WHERE vs HAVING
4. INNER JOIN vs LEFT JOIN

Each answer must be 2–4 minutes, according to the assignment instructions.

## Assignment Reference

[Official assignment repository](https://github.com/Apollo-Level2-Web-Dev/B8A3)

[Demo submission](https://github.com/Apollo-Level2-Web-Dev/B8A3/blob/main/demo-submission/README.md)

## Author

**Md Sizzad** (update if needed)

Batch 8 — Level 2 Web Development
