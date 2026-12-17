-- Run this file on connection: USER1

-- User 1 creates Books and BookTypes in its own schema.
-- =====================================================================

CREATE TABLE BookTypes (
  id        NUMBER PRIMARY KEY,
  type_name VARCHAR2(50) NOT NULL,
  fee_rate  NUMBER(5,2)  NOT NULL
);

CREATE TABLE Books (
  id           NUMBER PRIMARY KEY,
  title        VARCHAR2(200) NOT NULL,
  author       VARCHAR2(100),
  availability VARCHAR2(10) DEFAULT 'Available'
               CHECK (availability IN ('Available', 'Borrowed')),
  type_id      NUMBER REFERENCES BookTypes (id)
);

-- Object privileges (Lab 2: "Ahmed wants to insert data into Ali's table")
GRANT SELECT, INSERT ON BookTypes TO user2;
GRANT SELECT, INSERT ON Books     TO user2;
