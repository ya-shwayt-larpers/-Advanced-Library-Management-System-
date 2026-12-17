-- Run this file on connection: SYSTEM

-- Cleanup so the file can be run again (Lab 2: DROP USER ... CASCADE)
-- If you get "user does not exist" the first time, ignore it and go on.
DROP USER user1 CASCADE;
DROP USER user2 CASCADE;
DROP USER manager CASCADE;

-- Only if you ran the old file from SYSTEM by mistake (ignore errors):
-- DROP TRIGGER trg_log_user_creation;
-- DROP TABLE UserCreationLog;

-- Create the Manager user (Lab 2: "Real-World CREATE USER" slide)
CREATE USER manager IDENTIFIED BY manager123
  DEFAULT TABLESPACE users
  QUOTA UNLIMITED ON users;

-- Privileges Manager needs to create two users.
-- WITH ADMIN OPTION (Lab 2) lets Manager pass these privileges to User 1 / User 2.
GRANT CREATE SESSION TO manager WITH ADMIN OPTION;
GRANT CREATE TABLE, CREATE PROCEDURE, CREATE TRIGGER TO manager WITH ADMIN OPTION;
GRANT CREATE USER, CREATE SEQUENCE TO manager;

-- Database-level privilege for the AFTER CREATE ON DATABASE trigger
GRANT ADMINISTER DATABASE TRIGGER TO manager;
