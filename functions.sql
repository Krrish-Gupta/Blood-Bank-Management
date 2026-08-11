-- ==========================================
-- Blood Bank Management System
-- functions.sql
-- ==========================================

USE BloodBankManagement;

DELIMITER $$

-- ==========================================
-- 1. Calculate Donor Age
-- ==========================================

CREATE FUNCTION CalculateDonorAge(
    p_donor_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE donor_age INT;

    SELECT TIMESTAMPDIFF(
        YEAR,
        date_of_birth,
        CURDATE()
    )
    INTO donor_age
    FROM Donor
    WHERE donor_id = p_donor_id;

    RETURN donor_age;
END$$


-- ==========================================
-- 2. Count Donations Made by a Donor
-- ==========================================

CREATE FUNCTION GetDonationCount(
    p_donor_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE donation_count INT;

    SELECT COUNT(*)
    INTO donation_count
    FROM Donation
    WHERE donor_id = p_donor_id;

    RETURN donation_count;
END$$


-- ==========================================
-- 3. Get Available Units for a Blood Group
-- ==========================================

CREATE FUNCTION GetAvailableUnits(
    p_blood_group VARCHAR(3)
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE available_units INT;

    SELECT COALESCE(units_available, 0)
    INTO available_units
    FROM BloodInventory
    WHERE blood_group = p_blood_group;

    RETURN available_units;
END$$


-- ==========================================
-- 4. Get Total Blood Units in Inventory
-- ==========================================

CREATE FUNCTION GetTotalInventory()
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total_units INT;

    SELECT COALESCE(SUM(units_available), 0)
    INTO total_units
    FROM BloodInventory;

    RETURN total_units;
END$$


-- ==========================================
-- 5. Count Pending Blood Requests
-- ==========================================

CREATE FUNCTION GetPendingRequestCount()
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE pending_count INT;

    SELECT COUNT(*)
    INTO pending_count
    FROM BloodRequest
    WHERE status = 'Pending';

    RETURN pending_count;
END$$


-- ==========================================
-- 6. Get Total Blood Donated by a Donor
-- ==========================================

CREATE FUNCTION GetTotalDonatedML(
    p_donor_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE total_donated INT;

    SELECT COALESCE(SUM(quantity_ml), 0)
    INTO total_donated
    FROM Donation
    WHERE donor_id = p_donor_id;

    RETURN total_donated;
END$$

DELIMITER ;