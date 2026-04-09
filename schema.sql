-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: D
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c event_db


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS schedules;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS attendees;
DROP TABLE IF EXISTS venues;
-- DROP TABLE IF EXISTS schedules, events, attendees, venues CASCADE;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE attendees (
    attendee_id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE venues (
    venue_id SERIAL PRIMARY KEY,
    address VARCHAR(500) NOT NULL,
    venue_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255) NOT NULL,
    price NUMERIC(7, 2) NOT NULL,
    date TIMESTAMP NOT NULL,
    venue_id INTEGER REFERENCES venues(venue_id)
);

CREATE TABLE schedules (
    schedule_id SERIAL PRIMARY KEY,
    attendee_id INTEGER REFERENCES attendees(attendee_id),
    event_id INTEGER REFERENCES events(event_id)
);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO attendees (name, email) VALUES 
('Madam Evelin Dumby', 'evelinDumby@email.com'),
('GOATzalo', 'goatzalo@email.com'),
('Carmen', 'akwarddd@email.com');

INSERT INTO venues (address, venue_name) VALUES 
('123 Johnson Ave','Elsewhere'),
('123 Green Ave', 'Horse With No Name'),
('123 Marcy Ave', 'Where The Wild Things Are');

INSERT INTO events (event_name, price, date, venue_id) VALUES 
('WhatNot', 59.99, '2026-04-12 9:00 PM', 1),
('Dr.Seuss', 99.99, '2026-05-09 9:00 PM', 3),
('Marcy Day', 1000.99, '2026-09-13 3:00 PM', 2);

INSERT INTO schedules (attendee_id, event_id) VALUES 
(1, 2),
(2, 1),
(3, 3);

