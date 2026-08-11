-- ==========================================
-- Blood Bank Management System
-- triggers.sql
-- ==========================================

USE BloodBankManagement;

-- ==========================================
-- 1. Audit Table
-- Stores important inventory changes
-- ==========================================

CREATE TABLE IF NOT EXISTS Inventory_Audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    blood_group VARCHAR(3) NOT NULL,
    old_units INT NOT NULL,
    new_units INT NOT NULL,
    change_type VARCHAR(30) NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- ==========================================
-- 2. After Donation
-- Automatically increase inventory
-- ==========================================

DELIMITER $$

CREATE TRIGGER after_donation_insert
AFTER INSERT ON Donation
FOR EACH ROW
BEGIN
    DECLARE donor_blood_group VARCHAR(3);

    SELECT blood_group
    INTO donor_blood_group
    FROM Donor
    WHERE donor_id = NEW.donor_id;

    UPDATE BloodInventory
    SET units_available = units_available + 1
    WHERE blood_group = donor_blood_group;
END$$

DELIMITER ;


-- ==========================================
-- 3. Audit Inventory Increase
-- ==========================================

DELIMITER $$

CREATE TRIGGER after_inventory_update
AFTER UPDATE ON BloodInventory
FOR EACH ROW
BEGIN
    IF OLD.units_available <> NEW.units_available THEN

        INSERT INTO Inventory_Audit (
            blood_group,
            old_units,
            new_units,
            change_type
        )
        VALUES (
            NEW.blood_group,
            OLD.units_available,
            NEW.units_available,
            CASE
                WHEN NEW.units_available > OLD.units_available
                    THEN 'INCREASE'
                ELSE 'DECREASE'
            END
        );

    END IF;
END$$

DELIMITER ;


-- ==========================================
-- 4. Prevent Negative Inventory
-- ==========================================

DELIMITER $$

CREATE TRIGGER before_inventory_update
BEFORE UPDATE ON BloodInventory
FOR EACH ROW
BEGIN
    IF NEW.units_available < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Blood inventory cannot be negative';
    END IF;
END$$

DELIMITER ;


-- ==========================================
-- 5. Prevent Issuing an Unavailable Unit
-- ==========================================

DELIMITER $$

CREATE TRIGGER before_blood_issue_insert
BEFORE INSERT ON BloodIssue
FOR EACH ROW
BEGIN
    DECLARE unit_status VARCHAR(20);

    SELECT status
    INTO unit_status
    FROM BloodUnit
    WHERE unit_id = NEW.unit_id;

    IF unit_status <> 'Available' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Blood unit is not available for issue';
    END IF;
END$$

DELIMITER ;


-- ==========================================
-- 6. Mark Blood Unit as Issued
-- ==========================================

DELIMITER $$

CREATE TRIGGER after_blood_issue_insert
AFTER INSERT ON BloodIssue
FOR EACH ROW
BEGIN
    UPDATE BloodUnit
    SET status = 'Issued'
    WHERE unit_id = NEW.unit_id;
END$$

DELIMITER ;