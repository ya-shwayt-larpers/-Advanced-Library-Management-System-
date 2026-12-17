-- Run this file on connection: MANAGER

-- The log table must exist BEFORE the trigger
CREATE TABLE UserCreationLog (
  id            NUMBER PRIMARY KEY,
  username      VARCHAR2(128),
  created_by    VARCHAR2(128),
  creation_date TIMESTAMP
);

CREATE SEQUENCE seq_user_log;

-- DDL trigger: runs after every CREATE in the database,
-- but only logs when the new object is a USER
CREATE OR REPLACE TRIGGER trg_log_user_creation
AFTER CREATE ON DATABASE
BEGIN
  IF ora_dict_obj_type = 'USER' THEN
    INSERT INTO UserCreationLog
    VALUES (seq_user_log.NEXTVAL, ora_dict_obj_name, ora_login_user, SYSTIMESTAMP);
  END IF;
END;
/

-- Create User 1 and User 2 (the trigger records them)
CREATE USER user1 IDENTIFIED BY user1pass
  DEFAULT TABLESPACE users
  QUOTA UNLIMITED ON users;

CREATE USER user2 IDENTIFIED BY user2pass;

-- System privileges (Lab 2)
GRANT CREATE SESSION TO user1, user2;
GRANT CREATE TABLE, CREATE PROCEDURE, CREATE TRIGGER TO user1;

-- Checkpoint: USER1 and USER2 should appear here
SELECT * FROM UserCreationLog;
