-- =====================================================================
-- DBAS 1020 Final Project - build.sql
-- The Neighbourhood Tool Library
-- Name: <your name>
--
-- A volunteer-run library where members borrow tools (drills, ladders,
-- pressure washers) instead of buying them. Members leave a deposit on
-- each tool and show photo ID when they join.
--
-- PART 0 builds the starting database and fills it. DON'T EDIT PART 0.
-- Your work goes in PARTS 1-3 at the bottom.
--
-- BEFORE YOU START: Find & Replace  fp_firstname  ->  fp_<yourfirstname>
-- (e.g. fp_sam) in all three .sql files. Replace All is fine.
--
-- HOW TO RUN
--   Workbench: connect as root to 127.0.0.1:13306, open this file, run it all
--              (Ctrl+Shift+Enter).
--   PowerShell:
--     Get-Content build.sql | docker exec -i dbsec-lamp-db mysql -t -uroot -prootpassword
--
-- It must run top to bottom TWICE IN A ROW with no errors. It drops and
-- rebuilds your database each time, so that's always safe.
-- =====================================================================
DROP DATABASE IF EXISTS fp_firstname;
CREATE DATABASE fp_firstname;
USE fp_firstname;


-- =====================================================================
-- PART 0 - THE STARTING DATABASE (don't edit)
--
--   members  1 ---< loans >--- 1  tools
--
-- loans is the JUNCTION table: one member borrows many tools over time,
-- and one tool is borrowed by many members over time.
-- =====================================================================

CREATE TABLE members (
    member_id   INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(60)  NOT NULL,
    email       VARCHAR(100) NOT NULL,
    phone       VARCHAR(12)  NOT NULL,                  -- 902-555-0101
    licence_no  VARCHAR(20)  NOT NULL,                  -- photo ID shown at sign-up: SENSITIVE
    joined_on   DATE         NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE tools (
    tool_id     INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(60)  NOT NULL,
    category    VARCHAR(20)  NOT NULL,                  -- Power, Hand, Garden, Ladders, Cleaning
    deposit     DECIMAL(6,2) NOT NULL DEFAULT 0.00,
    status      ENUM('available', 'on loan', 'in repair') NOT NULL DEFAULT 'available'
);

CREATE TABLE loans (
    loan_id     INT AUTO_INCREMENT PRIMARY KEY,
    member_id   INT  NOT NULL,
    tool_id     INT  NOT NULL,
    loaned_on   DATE NOT NULL,
    due_on      DATE NOT NULL,
    returned_on DATE NULL,                              -- NULL = still out
    CONSTRAINT fk_loans_member FOREIGN KEY (member_id) REFERENCES members(member_id),
    CONSTRAINT fk_loans_tool   FOREIGN KEY (tool_id)   REFERENCES tools(tool_id)
);

INSERT INTO members (full_name, email, phone, licence_no, joined_on) VALUES
 ('Ava Chen',        'ava.chen@example.com',     '902-555-0101', 'NS-CHEN-880412',  '2026-09-02'),
 ('Liam Murphy',     'liam.murphy@example.com',  '902-555-0102', 'NS-MURP-910723',  '2026-09-05'),
 ('Noor Haddad',     'noor.haddad@example.com',  '902-555-0103', 'NS-HADD-950130',  '2026-09-12'),
 ('Owen MacLeod',    'owen.macleod@example.com', '902-555-0104', 'NS-MACL-790918',  '2026-09-20'),
 ('Priya Patel',     'priya.patel@example.com',  '902-555-0105', 'NS-PATE-020611',  '2026-10-01'),
 ('Marc Thibodeau',  'marc.t@example.com',       '902-555-0106', 'NS-THIB-850304',  '2026-10-08'),
 ('Grace Oduya',     'grace.oduya@example.com',  '902-555-0107', 'NS-ODUY-980827',  '2026-10-15'),
 ('Ben Sullivan',    'ben.sullivan@example.com', '902-555-0108', 'NS-SULL-670105',  '2026-11-03');

INSERT INTO tools (name, category, deposit, status) VALUES
 ('Cordless drill',        'Power',    20.00, 'on loan'),
 ('Circular saw',          'Power',    40.00, 'available'),
 ('Orbital sander',        'Power',    25.00, 'available'),
 ('Socket set',            'Hand',     10.00, 'on loan'),
 ('Stud finder',           'Hand',      5.00, 'available'),
 ('Pipe wrench',           'Hand',     10.00, 'available'),
 ('Hedge trimmer',         'Garden',   25.00, 'on loan'),
 ('Leaf blower',           'Garden',   30.00, 'available'),
 ('Wheelbarrow',           'Garden',   15.00, 'in repair'),
 ('Extension ladder',      'Ladders',  30.00, 'available'),
 ('Step ladder (6 ft)',    'Ladders',  15.00, 'available'),
 ('Pressure washer',       'Cleaning', 50.00, 'on loan'),
 ('Carpet cleaner',        'Cleaning', 45.00, 'available');

INSERT INTO loans (member_id, tool_id, loaned_on, due_on, returned_on) VALUES
 (1,  1, '2026-09-06', '2026-09-13', '2026-09-12'),
 (2, 12, '2026-09-08', '2026-09-15', '2026-09-17'),   -- 2 days late
 (3,  7, '2026-09-14', '2026-09-21', '2026-09-20'),
 (1, 10, '2026-09-27', '2026-10-04', '2026-10-03'),
 (4,  2, '2026-10-02', '2026-10-09', '2026-10-09'),
 (5, 13, '2026-10-04', '2026-10-11', '2026-10-16'),   -- 5 days late
 (2,  4, '2026-10-10', '2026-10-17', '2026-10-15'),
 (6,  3, '2026-10-12', '2026-10-19', '2026-10-18'),
 (7,  8, '2026-10-18', '2026-10-25', '2026-10-24'),
 (3, 11, '2026-10-25', '2026-11-01', '2026-11-01'),
 (4,  9, '2026-11-01', '2026-11-08', '2026-11-07'),   -- came back with a flat tire
 (6, 12, '2026-11-07', '2026-11-14', '2026-11-13'),
 (1,  5, '2026-11-14', '2026-11-21', '2026-11-20'),
 (8,  6, '2026-11-15', '2026-11-22', '2026-11-25'),   -- 3 days late
 (7,  7, '2026-11-20', '2026-11-27', NULL),           -- still out, overdue
 (5,  4, '2026-11-26', '2026-12-03', NULL),           -- still out
 (2,  1, '2026-11-28', '2026-12-05', NULL),           -- still out
 (8, 12, '2026-11-30', '2026-12-07', NULL);           -- still out


-- =====================================================================
-- PART 1 - FIX THE GAPS (ALTER TABLE, Week 4)
-- PART 0 is missing at least THREE constraints a real tool library
-- would want. Hints: look at members' email, the money column, and the
-- loan dates. Add TWO of them with ALTER TABLE. Above each, one line:
-- what bad data would this stop?
-- =====================================================================

-- Fix 1:


-- Fix 2:



-- =====================================================================
-- PART 2 - YOUR NEW TABLE(S)
-- Add 1 or 2 tables that join to the database with a FOREIGN KEY.
-- Somewhere in your new table(s) use at least one CHECK, plus at least
-- one of NOT NULL / UNIQUE / DEFAULT. Ideas are in the project spec.
-- One line: what is this table for?
-- =====================================================================



-- =====================================================================
-- PART 3 - SAMPLE DATA FOR YOUR NEW TABLE(S)
-- At least 5 realistic rows in each new table.
-- =====================================================================



-- =====================================================================
-- CHECK - row counts. Add your new table(s) to the list.
-- (If you choose backup & restore, this is what you screenshot.)
-- =====================================================================
SELECT 'members' AS tbl, COUNT(*) AS row_count FROM members
UNION ALL SELECT 'tools', COUNT(*) FROM tools
UNION ALL SELECT 'loans', COUNT(*) FROM loans;
-- UNION ALL SELECT '<your table>', COUNT(*) FROM <your table>;
