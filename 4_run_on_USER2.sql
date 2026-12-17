-- Run this file on connection: USER2

-- The table belongs to USER1, so we write user1. before the name.
-- =====================================================================

INSERT INTO user1.BookTypes VALUES (1, 'Regular Book',   1.00);
INSERT INTO user1.BookTypes VALUES (2, 'Reference Book', 2.50);

INSERT INTO user1.Books VALUES (1, 'Database System Concepts',  'Abraham Silberschatz', 'Available', 2);
INSERT INTO user1.Books VALUES (2, 'Oracle PL/SQL Programming', 'Steven Feuerstein',    'Available', 2);
INSERT INTO user1.Books VALUES (3, 'Introduction to Algorithms', 'Thomas H. Cormen',    'Available', 2);
INSERT INTO user1.Books VALUES (4, 'Clean Code',                 'Robert C. Martin',    'Available', 1);
INSERT INTO user1.Books VALUES (5, 'The Pragmatic Programmer',   'Andrew Hunt',         'Available', 1);

-- Don't forget to commit (Lab 2)
COMMIT;

-- Checkpoint: 5 rows
SELECT * FROM user1.Books;
