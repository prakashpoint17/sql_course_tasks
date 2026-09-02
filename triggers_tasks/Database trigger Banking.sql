# 2. Create Database

CREATE DATABASE Bank_Trigger_Demo;

USE Bank_Trigger_Demo;

# 3. Create acc_master
CREATE TABLE acc_master
(
    acc_no        INT PRIMARY KEY,
    acc_hold_name VARCHAR(100) NOT NULL,
    bank_balance  DECIMAL(12,2) NOT NULL DEFAULT 0.00
);

# 4. Insert Master Data

INSERT INTO acc_master
(acc_no, acc_hold_name, bank_balance)
VALUES
(1001, 'Arun Kumar', 10000.00),
(1002, 'Meena Raj',   15000.00),
(1003, 'Ravi Kumar',   8000.00),
(1004, 'Priya Devi',  25000.00),
(1005, 'Karthik S',   12000.00);

SELECT * FROM acc_master;

# 5. Create Transaction Table
CREATE TABLE tran_data
(
    tran_id   INT AUTO_INCREMENT PRIMARY KEY,
    acc_no    INT NOT NULL,
    tran_date DATE NOT NULL,
    tran_type ENUM('Deposit','Withdrawal') NOT NULL,
    tran_amt  DECIMAL(12,2) NOT NULL,
    remarks   VARCHAR(255),

    CONSTRAINT fk_tran_account
        FOREIGN KEY (acc_no)
        REFERENCES acc_master(acc_no)
);

# 6. First Trigger — Deposit

DELIMITER //

CREATE TRIGGER trg_deposit
AFTER INSERT ON tran_data
FOR EACH ROW
BEGIN

    IF NEW.tran_type = 'Deposit' THEN

        UPDATE acc_master
        SET bank_balance = bank_balance + NEW.tran_amt
        WHERE acc_no = NEW.acc_no;

    END IF;

END //

DELIMITER ;

# 7. Test the Deposit Trigger

INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-28', 'Deposit', 5000.00, 'Cash Deposit');

# 8. Second Trigger — Withdrawal

DELIMITER //

CREATE TRIGGER trg_withdrawal
AFTER INSERT ON tran_data
FOR EACH ROW
BEGIN

    IF NEW.tran_type = 'Withdrawal' THEN

        UPDATE acc_master
        SET bank_balance = bank_balance - NEW.tran_amt
        WHERE acc_no = NEW.acc_no;

    END IF;

END //

DELIMITER ;

# 9. Test Withdrawal

INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-28', 'Withdrawal', 3000.00, 'ATM Withdrawal');

# 10. Better Design — One Trigger for Both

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

DELIMITER ;

# drop the two earlier triggers first:

DROP TRIGGER IF EXISTS trg_deposit;
DROP TRIGGER IF EXISTS trg_withdrawal;

# 11. Complete Transaction Dataset
INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1001, '2026-08-28', 'Deposit',    5000.00, 'Cash Deposit'),
(1001, '2026-08-28', 'Withdrawal', 3000.00, 'ATM Withdrawal'),
(1002, '2026-08-28', 'Deposit',    7000.00, 'Salary Credit'),
(1003, '2026-08-28', 'Withdrawal', 2000.00, 'Online Payment'),
(1004, '2026-08-28', 'Deposit',    4000.00, 'Cash Deposit'),
(1005, '2026-08-28', 'Withdrawal', 1500.00, 'ATM Withdrawal');

SELECT * FROM tran_data;

SELECT * FROM acc_master;

# 12. Expected Balance Calculation

# 13. One More Important Trigger — Prevent Overdraft

INSERT INTO tran_data
(acc_no, tran_date, tran_type, tran_amt, remarks)
VALUES
(1003, '2026-08-28', 'Withdrawal', 10000, 'ATM Withdrawal');

DELIMITER //

CREATE TRIGGER trg_check_withdrawal
BEFORE INSERT ON tran_data
FOR EACH ROW
BEGIN

    DECLARE current_balance DECIMAL(12,2);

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

DELIMITER ;

/*
Balance = ₹6,000
Withdrawal = ₹10,000
Result:
❌ Insufficient balance
*/

	