DROP DATABASE IF EXISTS BloodBankManagement;
CREATE DATABASE BloodBankManagement;
USE BloodBankManagement;

CREATE TABLE Hospital (
    hospital_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE
);

CREATE TABLE Donor (
    donor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender ENUM('Male','Female','Other') NOT NULL,
    date_of_birth DATE NOT NULL,
    blood_group ENUM(
        'A+','A-',
        'B+','B-',
        'AB+','AB-',
        'O+','O-'
    ) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    last_donation_date DATE
);

CREATE TABLE Recipient (
    recipient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    gender ENUM('Male','Female','Other'),
    blood_group ENUM(
        'A+','A-',
        'B+','B-',
        'AB+','AB-',
        'O+','O-'
    ) NOT NULL,
    phone VARCHAR(15),
    city VARCHAR(50)
);

CREATE TABLE BloodInventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    blood_group ENUM(
        'A+','A-',
        'B+','B-',
        'AB+','AB-',
        'O+','O-'
    ) NOT NULL,
    units_available INT NOT NULL DEFAULT 0,
    CHECK (units_available >= 0)
);


CREATE TABLE Donation (
    donation_id INT AUTO_INCREMENT PRIMARY KEY,
    donor_id INT NOT NULL,
    hospital_id INT NOT NULL,
    donation_date DATE NOT NULL,
    quantity_ml INT NOT NULL,
    FOREIGN KEY (donor_id)
        REFERENCES Donor(donor_id)
        ON DELETE CASCADE,
    FOREIGN KEY (hospital_id)
        REFERENCES Hospital(hospital_id)
        ON DELETE CASCADE,
    CHECK(quantity_ml > 0)
);

CREATE TABLE BloodUnit (
    unit_id INT AUTO_INCREMENT PRIMARY KEY,
    donation_id INT NOT NULL,
    blood_group ENUM(
        'A+','A-',
        'B+','B-',
        'AB+','AB-',
        'O+','O-'
    ) NOT NULL,
    expiry_date DATE NOT NULL,
    status ENUM('Available','Issued','Expired')
        DEFAULT 'Available',
    FOREIGN KEY (donation_id)
        REFERENCES Donation(donation_id)
        ON DELETE CASCADE
);

CREATE TABLE BloodRequest (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    recipient_id INT NOT NULL,
    hospital_id INT NOT NULL,
    blood_group ENUM(
        'A+','A-',
        'B+','B-',
        'AB+','AB-',
        'O+','O-'
    ) NOT NULL,
    units_required INT NOT NULL,
    request_date DATE NOT NULL,
    status ENUM(
        'Pending',
        'Approved',
        'Rejected',
        'Completed'
    ) DEFAULT 'Pending',

    FOREIGN KEY(recipient_id)
        REFERENCES Recipient(recipient_id)
        ON DELETE CASCADE,

    FOREIGN KEY(hospital_id)
        REFERENCES Hospital(hospital_id)
        ON DELETE CASCADE,

    CHECK(units_required > 0)
);

CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_id INT NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    designation VARCHAR(50),
    phone VARCHAR(15),

    FOREIGN KEY(hospital_id)
        REFERENCES Hospital(hospital_id)
        ON DELETE CASCADE
);

CREATE TABLE BloodIssue (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    unit_id INT NOT NULL,
    issue_date DATE NOT NULL,

    FOREIGN KEY(request_id)
        REFERENCES BloodRequest(request_id)
        ON DELETE CASCADE,

    FOREIGN KEY(unit_id)
        REFERENCES BloodUnit(unit_id)
        ON DELETE CASCADE
);