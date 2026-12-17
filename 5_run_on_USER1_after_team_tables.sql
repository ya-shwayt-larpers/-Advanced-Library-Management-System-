-- Run this file on connection: USER1

-- Grants for Bonus 11/12: User 1 owns BorrowingRecords, so it can lock and
-- update it already. User 2 needs to insert into Penalties.
GRANT SELECT, INSERT ON Penalties TO user2;

-- Feature 10: total number of books currently borrowed (Lab 5: function)
CREATE OR REPLACE FUNCTION getBorrowedCount
RETURN NUMBER AS countBorrowed NUMBER;
BEGIN
  SELECT COUNT(*) INTO countBorrowed
  FROM BorrowingRecords
  WHERE return_date IS NULL
    AND status <> 'Returned';
  RETURN countBorrowed;
END;
/

-- Test (Lab 5: SELECT function FROM dual)
SELECT getBorrowedCount FROM dual;
