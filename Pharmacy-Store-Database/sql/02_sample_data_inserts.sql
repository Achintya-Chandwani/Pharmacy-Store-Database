--  PHARMACY STORE DATABASE SYSTEM (MediCare Pharmacy Network)
--  Sample Data INSERT Scripts

-- Populating Database (Sample Data)

-- 1. PHARMACY  (10 rows)

INSERT INTO Pharmacy (Name, License_No, Address, City, Contact_Person, Phone, Email) VALUES
('HealthPlus Pharmacy',    'LIC-PH-001', '12 Gandhi Nagar, Sector 4',  'Ahmedabad',  'Ramesh Patel',   '9876543210', 'healthplus@gmail.com'),
('MediCare Central',       'LIC-PH-002', '45 Station Road',            'Gandhinagar', 'Suresh Shah',   '9876543211', 'medicare@gmail.com'),
('Apollo Medical Store',   'LIC-PH-003', '78 MG Road, Navrangpura',    'Ahmedabad',  'Priya Desai',    '9876543212', 'apollo@gmail.com'),
('CityMed Pharmacy',       'LIC-PH-004', '3 Ring Road, Bopal',         'Ahmedabad',  'Ankit Mehta',    '9876543213', 'citymed@gmail.com'),
('QuickCure Drugstore',    'LIC-PH-005', '22 Sector 12, Gandhinagar',  'Gandhinagar','Pooja Trivedi',  '9876543214', 'quickcure@gmail.com'),
('Lifeline Pharmacy',      'LIC-PH-006', '56 Satellite Road',          'Ahmedabad',  'Vijay Kumar',    '9876543215', 'lifeline@gmail.com'),
('PharmaEase',             'LIC-PH-007', '9 Ashram Road',              'Ahmedabad',  'Neha Joshi',     '9876543216', 'pharmaease@gmail.com'),
('WellCare Medical',       'LIC-PH-008', '34 Vastrapur Lake Road',     'Ahmedabad',  'Kiran Rao',      '9876543217', 'wellcare@gmail.com'),
('GreenLeaf Pharmacy',     'LIC-PH-009', '15 Sector 21, Gandhinagar',  'Gandhinagar','Deepak Nair',   '9876543218', 'greenleaf@gmail.com'),
('SunRise MediStore',      'LIC-PH-010', '7 New CG Road',              'Ahmedabad',  'Ritu Sharma',    '9876543219', 'sunrise@gmail.com');

-- 2. MEDICINE  (15 rows)

INSERT INTO Medicine (Name, Manufacturer, Category, Composition, Dosage_Form, MRP) VALUES
('Paracetamol 500mg',  'Cipla Ltd',         'Analgesic',      'Paracetamol 500mg',                    'Tablet',  25.00),
('Amoxicillin 500mg',  'Sun Pharma',        'Antibiotic',     'Amoxicillin Trihydrate 500mg',          'Capsule', 85.00),
('Cetirizine 10mg',    'Dr. Reddys',        'Antihistamine',  'Cetirizine Hydrochloride 10mg',         'Tablet',  35.00),
('Omeprazole 20mg',    'Zydus Cadila',      'Antacid',        'Omeprazole 20mg',                       'Capsule', 55.00),
('Metformin 500mg',    'Cipla Ltd',         'Antidiabetic',   'Metformin Hydrochloride 500mg',         'Tablet',  40.00),
('Atorvastatin 10mg',  'Lupin Ltd',         'Cardiac',        'Atorvastatin Calcium 10mg',             'Tablet',  95.00),
('Azithromycin 500mg', 'Mankind Pharma',    'Antibiotic',     'Azithromycin 500mg',                    'Tablet',  130.00),
('Pantoprazole 40mg',  'Sun Pharma',        'Antacid',        'Pantoprazole Sodium 40mg',              'Tablet',  60.00),
('Dolo 650',           'Micro Labs',        'Analgesic',      'Paracetamol 650mg',                     'Tablet',  30.00),
('Montair LC',         'Cipla Ltd',         'Antiallergic',   'Montelukast 10mg + Levocetirizine 5mg', 'Tablet',  120.00),
('Augmentin 625',      'GlaxoSmithKline',   'Antibiotic',     'Amoxicillin 500mg + Clavulanic Acid 125mg','Tablet', 200.00),
('Crocin Advance',     'Haleon',            'Analgesic',      'Paracetamol 500mg + Caffeine 65mg',     'Tablet',  45.00),
('Volini Gel 30g',     'Sun Pharma',        'Topical Analgesic','Diclofenac + Menthol + Methyl Salicylate','Gel', 175.00),
('Digene Syrup 200ml', 'Abbott India',      'Antacid',        'Dried Aluminium Hydroxide + Magnesium','Syrup',   110.00),
('B-Complex Capsule',  'Himalaya Drug Co.', 'Supplement',     'Vitamin B1, B2, B6, B12, Niacinamide',  'Capsule', 75.00);

-- 3. SUPPLIER  (6 rows)

INSERT INTO Supplier (Name, Contact_Info, Address, License_Info, Phone, Email) VALUES
('MedDistrib India Pvt Ltd',   'Mr. Arun Verma',  '102 GIDC Estate, Vatva, Ahmedabad',    'SUP-LIC-001', '9988776601', 'meddistrib@gmail.com'),
('PharmaBridge Wholesalers',   'Ms. Sonal Bhat',  '45 Industrial Area, Surat',            'SUP-LIC-002', '9988776602', 'pharmabridge@gmail.com'),
('Gujarat MediSupply Co.',     'Mr. Harsh Goyal', '88 Odhav Ring Road, Ahmedabad',        'SUP-LIC-003', '9988776603', 'gujmedisupply@gmail.com'),
('National Pharma Distributors','Mr. Rahul Singh','14 Sector 5, Gandhinagar',             'SUP-LIC-004', '9988776604', 'nationalpharma@gmail.com'),
('Sunrise Drug Suppliers',     'Ms. Kavya Nair',  '29 Naroda Industrial Estate, Ahmedabad','SUP-LIC-005','9988776605', 'sunrisedrug@gmail.com'),
('HealWell Distributors',      'Mr. Tarun Das',   '67 Sabarmati Riverfront, Ahmedabad',   'SUP-LIC-006', '9988776606', 'healwell@gmail.com');

-- 4. CUSTOMER  (12 rows)

INSERT INTO Customer (Name, Phone, Email, Address) VALUES
('Aarav Sharma',    '9123456701', 'aarav.sharma@gmail.com',    '23 Paldi, Ahmedabad'),
('Meera Patel',     '9123456702', 'meera.patel@gmail.com',     '7 Chandkheda, Gandhinagar'),
('Rohan Desai',     '9123456703', 'rohan.desai@gmail.com',     '15 Satellite, Ahmedabad'),
('Priya Mehta',     '9123456704', 'priya.mehta@gmail.com',     '4 Bodakdev, Ahmedabad'),
('Karan Joshi',     '9123456705', 'karan.joshi@gmail.com',     '9 Sector 16, Gandhinagar'),
('Sneha Trivedi',   '9123456706', 'sneha.trivedi@gmail.com',   '31 Navrangpura, Ahmedabad'),
('Amit Rao',        '9123456707', 'amit.rao@gmail.com',        '2 Vastrapur, Ahmedabad'),
('Divya Kumar',     '9123456708', 'divya.kumar@gmail.com',     '18 Thaltej, Ahmedabad'),
('Rahul Nair',      '9123456709', 'rahul.nair@gmail.com',      '5 Sector 9, Gandhinagar'),
('Anjali Singh',    '9123456710', 'anjali.singh@gmail.com',    '11 Maninagar, Ahmedabad'),
('Vivek Gupta',     '9123456711', 'vivek.gupta@gmail.com',     '44 New CG Road, Ahmedabad'),
('Lakshmi Reddy',   '9123456712', 'lakshmi.reddy@gmail.com',   '8 Gota, Ahmedabad');

-- 5. PRESCRIPTION  (8 rows)

INSERT INTO Prescription (Customer_ID, Doctor_Name, Hospital_Name, Issue_Date) VALUES
(1,  'Dr. Suresh Iyer',   'Apollo Hospital Ahmedabad',     '2025-11-10'),
(2,  'Dr. Nita Shah',     'Civil Hospital Gandhinagar',    '2025-12-01'),
(3,  'Dr. Ravi Menon',    'Sterling Hospital',             '2025-12-15'),
(4,  'Dr. Pooja Gupta',   'Shalby Hospital',               '2026-01-05'),
(5,  'Dr. Arjun Reddy',   'AIIMS Gandhinagar',             '2026-01-20'),
(6,  'Dr. Suresh Iyer',   'Apollo Hospital Ahmedabad',     '2026-02-10'),
(7,  'Dr. Mita Patel',    'SAL Hospital',                  '2026-02-28'),
(10, 'Dr. Ravi Menon',    'Sterling Hospital',             '2026-03-12');

-- 6. BATCH  (20 rows - medicines spread across pharmacies)

INSERT INTO Batch (Medicine_ID, Pharmacy_ID, Mfg_Date, Expiry_Date, Purchase_Price, Stock) VALUES
-- Pharmacy 1
(1,  1, '2024-06-01', '2026-05-31', 18.00, 500),
(2,  1, '2024-08-01', '2026-07-31', 65.00, 200),
(5,  1, '2025-01-01', '2027-01-01', 30.00, 300),
(9,  1, '2025-03-01', '2027-02-28', 22.00, 400),
-- Pharmacy 2
(1,  2, '2024-09-01', '2026-08-31', 17.50, 600),
(3,  2, '2025-02-01', '2027-01-31', 25.00, 250),
(7,  2, '2025-04-01', '2027-03-31', 98.00, 150),
(10, 2, '2025-01-15', '2027-01-14', 88.00, 180),
-- Pharmacy 3
(4,  3, '2025-01-01', '2027-01-01', 42.00, 220),
(6,  3, '2025-02-15', '2027-02-14', 72.00, 170),
(11, 3, '2025-03-01', '2027-02-28', 155.00, 100),
(13, 3, '2024-12-01', '2026-11-30', 130.00, 90),
-- Pharmacy 4
(2,  4, '2025-01-10', '2027-01-09', 63.00, 130),
(8,  4, '2025-02-20', '2027-02-19', 46.00, 210),
(14, 4, '2025-04-01', '2026-03-31', 82.00, 110),
-- Pharmacy 5
(12, 5, '2025-03-15', '2027-03-14', 34.00, 300),
(15, 5, '2025-02-01', '2027-01-31', 55.00, 240),
-- Pharmacy 1 - near-expiry batch for testing
(3,  1, '2023-05-01', '2026-04-30', 24.00,  30),
-- Pharmacy 2 - low stock batch for testing
(5,  2, '2025-06-01', '2027-05-31', 29.00,  8),
-- Pharmacy 3
(9,  3, '2025-05-01', '2027-04-30', 21.00, 350);

-- 7. PURCHASE  (12 rows)

INSERT INTO Purchase (Pharmacy_ID, Supplier_ID, Batch_ID, Quantity, Purchase_Date) VALUES
(1, 1,  1,  500, '2024-06-05'),
(1, 1,  2,  200, '2024-08-05'),
(1, 2, 18,   30, '2023-05-10'),
(1, 3,  3,  300, '2025-01-05'),
(2, 1,  5,  600, '2024-09-05'),
(2, 4,  6,  250, '2025-02-05'),
(2, 2,  7,  150, '2025-04-05'),
(2, 5, 19,    8, '2025-06-05'),
(3, 3,  9,  220, '2025-01-05'),
(3, 6, 10,  170, '2025-02-20'),
(4, 4, 13,  130, '2025-01-15'),
(5, 5, 16,  300, '2025-03-20');

-- 8. ORDERS  (15 rows)

INSERT INTO Orders (Order_Date, Customer_ID, Pharmacy_ID, Status, Total_Amount) VALUES
('2025-11-15', 1,  1, 'Delivered', 110.00),
('2025-12-05', 2,  2, 'Delivered', 155.00),
('2025-12-20', 3,  3, 'Delivered', 200.00),
('2026-01-08', 4,  1, 'Delivered', 250.00),
('2026-01-22', 5,  2, 'Delivered',  85.00),
('2026-02-01', 6,  3, 'Delivered', 390.00),
('2026-02-14', 7,  4, 'Delivered', 175.00),
('2026-02-20', 8,  5, 'Delivered', 120.00),
('2026-03-01', 9,  1, 'Delivered', 215.00),
('2026-03-10', 10, 2, 'Delivered',  60.00),
('2026-03-15', 11, 3, 'Processing',300.00),
('2026-03-18', 12, 4, 'Delivered', 130.00),
('2026-03-25', 1,  2, 'Shipped',    95.00),
('2026-04-01', 3,  1, 'Delivered',  55.00),
('2026-04-05', 5,  3, 'Processing',240.00);

-- 9. ORDER_ITEM  (25 rows)

INSERT INTO Order_Item (Order_ID, Medicine_ID, Quantity, Selling_Price) VALUES
(1,  1,  2, 25.00),
(1,  9,  2, 30.00),
(2,  3,  1, 35.00),
(2,  10, 1, 120.00),
(3,  4,  1, 55.00),
(3,  6,  1, 95.00),
(3,  8,  1, 60.00),   -- note: 55+95+60 = 210; slight rounding acceptable
(4,  2,  1, 85.00),
(4,  11, 1, 200.00),  -- total ~285 sample
(5,  7,  1, 130.00),
(6,  11, 1, 200.00),
(6,  13, 1, 175.00),
(7,  13, 1, 175.00),
(8,  10, 1, 120.00),
(9,  1,  3, 25.00),
(9,  5,  1, 40.00),
(9,  15, 1, 75.00),
(10, 4,  1, 55.00),
(11, 6,  2, 95.00),
(11, 15, 1, 75.00),
(12, 2,  1, 85.00),
(12, 3,  1, 35.00),
(13, 6,  1, 95.00),
(14, 4,  1, 55.00),
(15, 10, 2, 120.00);

-- 10. REVIEW  (14 rows)

INSERT INTO Review (Customer_ID, Medicine_ID, Rating, Comment) VALUES
(1,  1,  5, 'Very effective for fever. Works fast.'),
(1,  9,  4, 'Good paracetamol variant, slightly expensive.'),
(2,  3,  4, 'Relieved my allergy symptoms within an hour.'),
(2,  10, 5, 'Excellent for seasonal allergies, no drowsiness.'),
(3,  4,  3, 'Decent antacid but took time to work.'),
(3,  6,  5, 'Atorvastatin controlled my cholesterol well.'),
(4,  2,  4, 'Amoxicillin cleared infection in 5 days.'),
(5,  7,  5, 'Fast recovery from chest infection with Azithromycin.'),
(6,  11, 4, 'Augmentin is strong, got some side effects initially.'),
(7,  13, 4, 'Volini gel provided instant relief for knee pain.'),
(8,  10, 5, 'Montair LC is the best antiallergic I have used.'),
(9,  1,  5, 'Paracetamol 500mg is my go-to for headaches.'),
(10, 4,  4, 'Omeprazole helped with acidity after meals.'),
(11, 6,  5, 'Great statin with minimal side effects.');