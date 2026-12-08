-- =====================================================================
-- DBAS 1020 Final Project - security.sql
-- Run as root, after build.sql.
-- =====================================================================

-- =====================================================================
-- CONTROL A - LEAST PRIVILEGE (everyone)
-- =====================================================================
DROP USER IF EXISTS 'fp_app'@'%', 'fp_reporter'@'%';

-- fp_app: the front-desk app. SELECT, INSERT, UPDATE, DELETE on
-- fp_firstname only. Nothing else.


-- fp_reporter: the volunteer who writes the monthly usage report.
-- SELECT only, and it must NOT be able to read members.licence_no.
-- Grant table by table (db.table) or column by column - never db.*


-- What I kept away from fp_reporter, and why (one sentence):
--

SHOW GRANTS FOR 'fp_app'@'%';
SHOW GRANTS FOR 'fp_reporter'@'%';
-- Screenshot -> evidence/A1_grants.png

-- PROVE IT: open a NEW Workbench connection as fp_reporter and run
--   SELECT licence_no FROM fp_firstname.members;
-- Screenshot the error (1142 or 1143) -> evidence/A2_refused.png


-- =====================================================================
-- CONTROL B - I chose:  <option name from the spec>
-- =====================================================================
-- Put the SQL for your control here. If your control is commands
-- (backup & restore, TLS) or PHP, paste the commands / file name here
-- as comments.

