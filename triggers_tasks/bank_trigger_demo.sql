-- Bank_Trigger_Demo

-- Our system has:

-- ACC_MASTER
--      |
--      | 1
--      |
--      | many
--      ↓
-- TRAN_DATA
-- acc_master

-- Stores the current state of an account.

-- acc_no
-- acc_hold_name
-- bank_balance

-- Example:

-- 1001 | Arun Kumar | 10000
-- tran_data

-- Stores individual transactions.

-- tran_id
-- acc_no
-- tran_date
-- tran_type
-- tran_amt
-- remarks

-- Example:

-- 1 | 1001 | 2026-08-28 | Deposit | 5000 | Cash Deposit

-- So:

-- Account
--   ↓
-- has
--   ↓
-- many transactions

-- That's why:

-- acc_master.acc_no

-- is referenced by:

-- tran_data.acc_no

-- through the foreign key.


# 1. Create Database

CREATE DATABASE Bank_Trigger_Demo;

USE Bank_Trigger_Demo;

-- CREATE DATABASE
--       ↓
-- Bank_Trigger_Demo created
--       ↓
-- USE
--       ↓
-- All following tables belong to this database


SELECT DATABASE();

# 2. Create the Account Table

CREATE TABLE acc_master
(
    acc_no INT PRIMARY KEY,
    acc_hold_name VARCHAR(100) NOT NULL,
    bank_balance DECIMAL(12,2) NOT NULL DEFAULT 0.00
);

# 3. Insert Master Data
INSERT INTO acc_master (acc_no,acc_hold_name,bank_balance)
VALUES
(1001, 'Arun Kumar', 10000.00),
(1002, 'Meena Raj', 15000.00),
(1003, 'Ravi Kumar',  8000.00),
(1004, 'Priya Devi', 25000.00),
(1005, 'Karthik S',  12000.00);

SELECT * FROM acc_master;

# 4. Now Create Transaction Table
CREATE TABLE tran_data
(
    tran_id INT AUTO_INCREMENT PRIMARY KEY,
    acc_no INT NOT NULL,
    tran_date DATE NOT NULL,
    tran_type ENUM("Deposit","Withdrawal") NOT NULL,
    tran_amt DECIMAL(12,2) NOT NULL,
    remarks VARCHAR(250),

    CONSTRAINT fk_tran_account
    FOREIGN KEY (acc_no)
    REFERENCES acc_master(acc_no)
);

DROP TABLE tran_data;
DROP TABLE acc_master;

-- The important relationship is:

-- acc_master
-- ----------------
-- acc_no
-- 1001
-- 1002
-- 1003
--    ↑
--    |
--    | FOREIGN KEY
--    |
-- tran_data
-- ----------------
-- acc_no
-- 1001
-- 1001
-- 1002

-- One account can have many transactions.

-- Therefore:

-- acc_master 1 ─────────── N tran_data


# 5. Lets first perform a transaction without a trigger.

INSERT INTO tran_data
(acc_no,tran_date,tran_type,tran_amt,remarks)
VALUES
(1001, '2026-08-28', 'Deposit', 5000.00, 'Cash Deposit');

SELECT * FROM tran_data; -- new transaction inserted
SELECT * FROM acc_master; -- the balance is not updated 

-- inserting into tran_data does not automatically change acc_master.

-- We would have to manually execute:

UPDATE acc_master
SET bank_balance = bank_balance + (
    SELECT tran_amt
    FROM tran_data
    WHERE acc_no = 1001
)
WHERE acc_no = 1001;

-- This is exactly the problem that triggers solve.

# 6. Our First Trigger

-- INSERT Deposit
--       ↓
-- Trigger automatically fires
--       ↓
-- Increase bank_balance

-- OLD = before
-- NEW = after

-- A trigger does not go backward and process old rows.

DELIMITER //

CREATE TRIGGER tran_deposit
AFTER INSERT ON tran_data
FOR EACH ROW 
BEGIN

    IF NEW.tran_type = 'Deposit' THEN

        UPDATE acc_master
        SET bank_balance = bank_balance + NEW.tran_amt
        WHERE acc_no = NEW.acc_no;
    END IF;

END
// DELIMITER;

SELECT *
FROM acc_master;

# 7. Inserting after trigger created for Deposit

INSERT INTO tran_data
(acc_no,tran_data,tran_type,tran_amt,remarks)
VALUES
(1002, '2026-08-28', 'Deposit', 2000.00, 'Cash Deposit');

-- Whenever a Withdrawal is inserted, automatically decrease the balance.
DELIMITER //

CREATE TRIGGER trg_withdrawal
AFTER INSERT ON tran_data
FOR EACH ROW
BEGIN

    IF NEW.tran_type = 'Widthdrawal' THEN

        UPDATE acc_master
        SET bank_balance = bank_balance - NEW.tran_amt
        WHERE acc_no = NEW.acc_no;

    END IF;

END //

DELIMETER;

INSERT INTO tran_data
(acc_no, tran_data, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-30', 'Withdrawal', 3000, 'ATM Withdrawal');

--  BEFORE Withdrawal Trigger

DELIMITER //

CREATE TRIGGER trg_check_withdrawal
BEFORE INSERT ON tran_data
FOR EACH ROW
BEGIN

    DECLARE current_balance DECIMAL(20,2);

    IF NEW.tran_type = 'Withdrawal' THEN

        SELECT bank_balance
        INTO current_balance
        FROM acc_master
        WHERE acc_no = NEW.acc_no;

        IF NEW.tran_amt > current_balance THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Insufficient balance';

        END IF;

    END IF;

END //

DELIMITER;


INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-30', 'Withdrawal', 3000, 'ATM Withdrawal');

DROP TRIGGER IF EXISTS trg_deposit;
DROP TRIGGER IF EXISTS trg_withdrawal;
DROP TRIGGER IF EXISTS trg_update_balance;

DELIMITER // 

CREATE TRIGGER trg_update_balance
AFTER INSERT ON tran_data
FOR EACH ROW
BEGIN
    IF NEW.tran_type = 'Deposit' THEN
        UPDATE acc_master
        SET bank_balance = bank_balance + NEW.tran_amt
        WHERE acc_no = NEW.acc_no;

    ELSEIF NEW.tran_type = 'Withdrawal' THEN
        UPDATE acc_master
        SET bank_balance = bank_balance - NEW.tran_amt
        WHERE acc_no = NEW.acc_no;

    END IF;

END //
    
DELIMITER;

ALTER TABLE tran_data RENAME COLUMN tran_data TO tran_date;   

INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-31', 'Withdrawal', 2000, 'ATM Withdrawal');

INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-31', 'Withdrawal', 30000, 'ATM Withdrawal');


INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-31', 'Deposit', 30000, 'ATM Deposit');

SELECT *
FROM acc_master;

DELETE FROM tran_data 
WHERE tran_id IN (1,2,3,4);


DELIMITER //

CREATE TRIGGER trg_check_withdrawal
BEFORE INSERT ON tran_data
FOR EACH ROW
BEGIN

    DECLARE current_balance DECIMAL(20,2);

    IF NEW.tran_type = 'Withdrawal' THEN

        SELECT bank_balance
        INTO current_balance
        FROM acc_master
        WHERE acc_no = NEW.acc_no;

        IF NEW.tran_amt > current_balance THEN

            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = "Insufficient Balance";

        END IF;

    END IF;

END //
DELIMITER;


