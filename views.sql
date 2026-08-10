
USE BloodBankManagement;

CREATE VIEW Available_Blood_Inventory AS
SELECT
    blood_group,
    units_available
FROM BloodInventory
WHERE units_available > 0;

CREATE VIEW Donor_Summary AS
SELECT
    donor_id,
    CONCAT(first_name, ' ', last_name) AS donor_name,
    blood_group,
    city,
    phone,
    last_donation_date
FROM Donor;

CREATE VIEW Donation_Report AS
SELECT
    d.donation_id,
    CONCAT(do.first_name, ' ', do.last_name) AS donor_name,
    h.hospital_name,
    d.donation_date,
    d.quantity_ml
FROM Donation d
JOIN Donor do
ON d.donor_id = do.donor_id
JOIN Hospital h
ON d.hospital_id = h.hospital_id;

CREATE VIEW Pending_Blood_Requests AS
SELECT
    br.request_id,
    CONCAT(r.first_name, ' ', r.last_name) AS recipient_name,
    h.hospital_name,
    br.blood_group,
    br.units_required,
    br.request_date
FROM BloodRequest br
JOIN Recipient r
ON br.recipient_id = r.recipient_id
JOIN Hospital h
ON br.hospital_id = h.hospital_id
WHERE br.status = 'Pending';

CREATE VIEW Hospital_Donation_Summary AS
SELECT
    h.hospital_name,
    COUNT(d.donation_id) AS total_donations
FROM Hospital h
LEFT JOIN Donation d
ON h.hospital_id = d.hospital_id
GROUP BY h.hospital_name;

CREATE VIEW Blood_Stock_Summary AS
SELECT
    blood_group,
    units_available,
    CASE
        WHEN units_available >= 15 THEN 'High'
        WHEN units_available >= 8 THEN 'Medium'
        ELSE 'Low'
    END AS stock_level
FROM BloodInventory;

CREATE VIEW Recipient_Details AS
SELECT
    recipient_id,
    CONCAT(first_name, ' ', last_name) AS recipient_name,
    blood_group,
    city,
    phone
FROM Recipient;

CREATE VIEW Issued_Blood_Report AS
SELECT
    bi.issue_id,
    CONCAT(r.first_name, ' ', r.last_name) AS recipient_name,
    bu.blood_group,
    bi.issue_date
FROM BloodIssue bi
JOIN BloodRequest br
ON bi.request_id = br.request_id
JOIN Recipient r
ON br.recipient_id = r.recipient_id
JOIN BloodUnit bu
ON bi.unit_id = bu.unit_id;