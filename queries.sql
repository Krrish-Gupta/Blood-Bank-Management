USE BloodBankManagement;

SELECT * FROM Donor;

SELECT * FROM Recipient;

SELECT * FROM Hospital;

SELECT * FROM BloodInventory;

SELECT * FROM BloodRequest;

SELECT *
FROM Donor
WHERE blood_group = 'O+';

SELECT *
FROM Donor
WHERE city = 'Jammu';

SELECT *
FROM BloodRequest
WHERE status = 'Pending';

SELECT *
FROM BloodUnit
WHERE status = 'Available';

SELECT *
FROM Donor
ORDER BY first_name;

SELECT *
FROM BloodInventory
ORDER BY units_available DESC;

SELECT COUNT(*) AS Total_Donors
FROM Donor;

SELECT COUNT(*) AS Total_Hospitals
FROM Hospital;

SELECT AVG(units_available) AS Average_Units
FROM BloodInventory;

SELECT MAX(units_available) AS Maximum_Units
FROM BloodInventory;

SELECT MIN(units_available) AS Minimum_Units
FROM BloodInventory;

SELECT blood_group,
COUNT(*) AS Total_Donors
FROM Donor
GROUP BY blood_group;

SELECT status,
COUNT(*) AS Total
FROM BloodRequest
GROUP BY status;

SELECT blood_group,
COUNT(*) AS Total
FROM Donor
GROUP BY blood_group
HAVING COUNT(*) > 1;

SELECT
d.donation_id,
don.first_name,
don.last_name,
d.donation_date,
d.quantity_ml
FROM Donation d
INNER JOIN Donor don
ON d.donor_id = don.donor_id;

SELECT
h.hospital_name,
d.donation_id
FROM Hospital h
LEFT JOIN Donation d
ON h.hospital_id = d.hospital_id;

SELECT
r.request_id,
rec.first_name,
h.hospital_name,
r.status
FROM BloodRequest r
JOIN Recipient rec
ON r.recipient_id = rec.recipient_id
JOIN Hospital h
ON r.hospital_id = h.hospital_id;


SELECT *
FROM Donor
WHERE blood_group IN
(
SELECT blood_group
FROM BloodInventory
);

SELECT hospital_name
FROM Hospital h
WHERE EXISTS
(
SELECT *
FROM Donation d
WHERE d.hospital_id = h.hospital_id
);

SELECT
blood_group,
units_available,
CASE
WHEN units_available >= 15 THEN 'High'
WHEN units_available >= 8 THEN 'Medium'
ELSE 'Low'
END AS Stock_Level
FROM BloodInventory;