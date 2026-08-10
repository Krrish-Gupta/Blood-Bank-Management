USE BloodBankManagement;

DELIMITER $$

CREATE PROCEDURE AddDonor(
    IN p_first_name VARCHAR(50),
    IN p_last_name VARCHAR(50),
    IN p_gender ENUM('Male','Female','Other'),
    IN p_dob DATE,
    IN p_blood_group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
    IN p_phone VARCHAR(15),
    IN p_email VARCHAR(100),
    IN p_city VARCHAR(50)
)
BEGIN
    INSERT INTO Donor(
        first_name,
        last_name,
        gender,
        date_of_birth,
        blood_group,
        phone,
        email,
        city
    )
    VALUES(
        p_first_name,
        p_last_name,
        p_gender,
        p_dob,
        p_blood_group,
        p_phone,
        p_email,
        p_city
    );
END$$

CREATE PROCEDURE SearchDonorByBloodGroup(
    IN p_blood_group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-')
)
BEGIN
    SELECT *
    FROM Donor
    WHERE blood_group = p_blood_group;
END$$

CREATE PROCEDURE GetBloodInventory()
BEGIN
    SELECT *
    FROM BloodInventory
    ORDER BY blood_group;
END$$


CREATE PROCEDURE AddBloodRequest(
    IN p_recipient_id INT,
    IN p_hospital_id INT,
    IN p_blood_group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
    IN p_units_required INT,
    IN p_request_date DATE
)
BEGIN
    INSERT INTO BloodRequest(
        recipient_id,
        hospital_id,
        blood_group,
        units_required,
        request_date
    )
    VALUES(
        p_recipient_id,
        p_hospital_id,
        p_blood_group,
        p_units_required,
        p_request_date
    );
END$$

CREATE PROCEDURE UpdateInventory(
    IN p_blood_group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
    IN p_units INT
)
BEGIN
    UPDATE BloodInventory
    SET units_available = units_available + p_units
    WHERE blood_group = p_blood_group;
END$$

CREATE PROCEDURE DonationReport()
BEGIN
    SELECT
        d.donation_id,
        CONCAT(do.first_name,' ',do.last_name) AS donor_name,
        h.hospital_name,
        d.quantity_ml,
        d.donation_date
    FROM Donation d
    JOIN Donor do
        ON d.donor_id = do.donor_id
    JOIN Hospital h
        ON d.hospital_id = h.hospital_id
    ORDER BY d.donation_date DESC;
END$$

CREATE PROCEDURE PendingRequests()
BEGIN
    SELECT *
    FROM BloodRequest
    WHERE status='Pending';
END$$

CREATE PROCEDURE HospitalDonationSummary()
BEGIN
    SELECT
        h.hospital_name,
        COUNT(d.donation_id) AS total_donations
    FROM Hospital h
    LEFT JOIN Donation d
    ON h.hospital_id = d.hospital_id
    GROUP BY h.hospital_name;
END$$

DELIMITER ;