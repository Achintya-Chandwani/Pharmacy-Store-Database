-- POSTGRESQL DDL SCRIPT
-- Pharmacy Store Database Management System

DROP TABLE IF EXISTS Review CASCADE;
DROP TABLE IF EXISTS Supplier_Medicine CASCADE;
DROP TABLE IF EXISTS Order_Item CASCADE;
DROP TABLE IF EXISTS Batch CASCADE;
DROP TABLE IF EXISTS Prescription CASCADE;
DROP TABLE IF EXISTS Orders CASCADE;
DROP TABLE IF EXISTS Customer CASCADE;
DROP TABLE IF EXISTS Supplier CASCADE;
DROP TABLE IF EXISTS Medicine CASCADE;
DROP TABLE IF EXISTS Pharmacy CASCADE;

-- Table 1. Pharmacy
CREATE TABLE Pharmacy (
   Pharmacy_ID SERIAL PRIMARY KEY,
   Name VARCHAR(100) NOT NULL,
   License_No VARCHAR(50) NOT NULL UNIQUE,
   Address TEXT,
   City VARCHAR(50),
   Phone VARCHAR(15),
   Email VARCHAR(100)
);

-- Table 2. Medicine
CREATE TABLE Medicine (
   Medicine_ID SERIAL PRIMARY KEY,
   Name VARCHAR(100) NOT NULL,
   Manufacturer VARCHAR(100),
   Category VARCHAR(50),
   Composition TEXT,
   Dosage_Form VARCHAR(50),
   MRP NUMERIC(10,2)
);

-- Table 3. Supplier
CREATE TABLE Supplier (
   Supplier_ID SERIAL PRIMARY KEY,
   Name VARCHAR(100),
   Contact_Info VARCHAR(100),
   Address TEXT,
   License_Info VARCHAR(100)
);

-- Table 4. Customer
CREATE TABLE Customer (
   Customer_ID SERIAL PRIMARY KEY,
   Name VARCHAR(100),
   Phone VARCHAR(15),
   Email VARCHAR(100),
   Address TEXT
);

-- Table 5. Orders
CREATE TABLE Orders (
   Order_ID SERIAL PRIMARY KEY,
   Order_Date DATE NOT NULL,
   Customer_ID INT REFERENCES Customer(Customer_ID),
   Pharmacy_ID INT REFERENCES Pharmacy(Pharmacy_ID),
   Status VARCHAR(50),
   Total_Amount NUMERIC(10,2)
);

-- Table 6. Prescription
CREATE TABLE Prescription (
   Prescription_ID SERIAL PRIMARY KEY,
   Customer_ID INT REFERENCES Customer(Customer_ID),
   Doctor_Name VARCHAR(100),
   Hospital_Name VARCHAR(100),
   Issue_Date DATE
);

-- Table 7. Batch (Inventory)
CREATE TABLE Batch (
   Batch_ID SERIAL PRIMARY KEY,
   Medicine_ID INT REFERENCES Medicine(Medicine_ID),
   Pharmacy_ID INT REFERENCES Pharmacy(Pharmacy_ID),
   Mfg_Date DATE,
   Expiry_Date DATE,
   Purchase_Price NUMERIC(10,2),
   Stock INT
);

-- Table 8. Order_Item
CREATE TABLE Order_Item (
   Order_ID INT REFERENCES Orders(Order_ID),
   Medicine_ID INT REFERENCES Medicine(Medicine_ID),
   Quantity INT NOT NULL,
   Selling_Price NUMERIC(10,2),

   PRIMARY KEY (Order_ID, Medicine_ID)
);

-- Table 9. Supplier_Medicine
CREATE TABLE Supplier_Medicine (
   Supplier_ID INT REFERENCES Supplier(Supplier_ID),
   Medicine_ID INT REFERENCES Medicine(Medicine_ID),
   Supply_Details TEXT,

   PRIMARY KEY (Supplier_ID, Medicine_ID)
);

-- Table 10. Review
CREATE TABLE Review (
   Customer_ID INT REFERENCES Customer(Customer_ID),
   Medicine_ID INT REFERENCES Medicine(Medicine_ID),
   Rating INT CHECK (Rating BETWEEN 1 AND 5),
   Comment TEXT,

   PRIMARY KEY (Customer_ID, Medicine_ID)
);
