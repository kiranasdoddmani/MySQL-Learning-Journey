USE SQL_Practice;

CREATE TABLE Bank_Account (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);

INSERT INTO Bank_Account VALUES
(1, 'Kiran', 5000),
(2, 'Priya', 3000);

SELECT * FROM Bank_Account;

UPDATE Bank_Account
SET balance=5000
WHERE id=2;

SET AUTOCOMMIT = 0;

UPDATE Bank_Account
SET balance=3000
WHERE id=2;

ROLLBACK;

COMMIT;