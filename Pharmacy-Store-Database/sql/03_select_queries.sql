--  PHARMACY STORE DATABASE SYSTEM (MediCare Pharmacy Network)
--  Retrieval Queries, Query Text + SQL SELECT Solutions

--  SECTION 1: GUEST QUERIES

-- Q1. Search medicines by name, manufacturer, or category. (Demonstrates ILIKE search)
-- Query Text:
-- Find all medicines whose name, manufacturer, or category contains the keyword 'cipla' (case-insensitive).

SELECT Medicine_ID,
       Name,
       Manufacturer,
       Category,
       Dosage_Form,
       MRP
FROM   Medicine
WHERE  Name         ILIKE '%cipla%'
    OR Manufacturer ILIKE '%cipla%'
    OR Category     ILIKE '%cipla%'
ORDER  BY Name;


-- Q2. View detailed information for a specific medicine.
-- Query Text:
-- Display the full details of the medicine named 'Montair LC'.

SELECT *
FROM   Medicine
WHERE  Name = 'Montair LC';


-- Q3. Compare prices (MRP and selling price) of the same medicine across all pharmacies that stock it.
-- Query Text:
-- For each pharmacy that stocks 'Paracetamol 500mg', show the pharmacy name, city, MRP, and the selling price from recent orders (or batch purchase price if never sold).

SELECT p.Name AS Pharmacy,
       p.City,
       m.MRP,
       b.Purchase_Price,
       COALESCE(AVG(oi.Selling_Price), m.MRP) AS Avg_Selling_Price
FROM   Batch b
JOIN   Medicine m  ON m.Medicine_ID = b.Medicine_ID
JOIN   Pharmacy p  ON p.Pharmacy_ID = b.Pharmacy_ID
LEFT JOIN Order_Item oi ON oi.Medicine_ID = b.Medicine_ID
LEFT JOIN Orders     o  ON o.Order_ID     = oi.Order_ID
                       AND o.Pharmacy_ID  = b.Pharmacy_ID
WHERE  m.Name = 'Paracetamol 500mg'
GROUP  BY p.Name, p.City, m.MRP, b.Purchase_Price
ORDER  BY Avg_Selling_Price;


-- Q4. List all pharmacies that sell a particular medicine.
-- Query Text:
-- Which pharmacies currently stock 'Azithromycin 500mg' with stock greater than zero?

SELECT p.Pharmacy_ID,
       p.Name AS Pharmacy_Name,
       p.City,
       p.Phone,
       SUM(b.Stock) AS Total_Stock
FROM   Pharmacy p
JOIN   Batch b ON b.Pharmacy_ID = p.Pharmacy_ID
JOIN   Medicine m ON m.Medicine_ID = b.Medicine_ID
WHERE  m.Name = 'Azithromycin 500mg'
  AND  b.Stock > 0
GROUP  BY p.Pharmacy_ID, p.Name, p.City, p.Phone
ORDER  BY Total_Stock DESC;


-- Q5. Check medicine availability (stock > 0) across all pharmacies in a given city.
-- Query Text:
-- List all medicines available (stock > 0) in pharmacies located in Ahmedabad.

SELECT m.Name AS Medicine,
       m.Category,
       p.Name AS Pharmacy,
       b.Stock,
       b.Expiry_Date
FROM   Batch b
JOIN   Medicine m ON m.Medicine_ID = b.Medicine_ID
JOIN   Pharmacy p ON p.Pharmacy_ID = b.Pharmacy_ID
WHERE  p.City  = 'Ahmedabad'
  AND  b.Stock > 0
ORDER  BY m.Name, p.Name;


--  SECTION 2: CUSTOMER QUERIES


-- Q6. View complete order history of a specific customer.
-- Query Text:
-- Show all orders placed by customer 'Aarav Sharma', including pharmacy name, order date, status, and total amount.

SELECT o.Order_ID,
       o.Order_Date,
       ph.Name         AS Pharmacy,
       o.Status,
       o.Total_Amount
FROM   Orders   o
JOIN   Customer c  ON c.Customer_ID = o.Customer_ID
JOIN   Pharmacy ph ON ph.Pharmacy_ID = o.Pharmacy_ID
WHERE  c.Name = 'Aarav Sharma'
ORDER  BY o.Order_Date DESC;


-- Q7. Show medicines in a particular order (shopping receipt view).
-- Query Text:
-- List all medicines, quantities, and prices for Order ID 6.

SELECT m.Name          AS Medicine,
       m.Dosage_Form,
       oi.Quantity,
       oi.Selling_Price,
       (oi.Quantity * oi.Selling_Price) AS Line_Total
FROM   Order_Item oi
JOIN   Medicine   m  ON m.Medicine_ID = oi.Medicine_ID
WHERE  oi.Order_ID = 6;


-- Q8. Retrieve all prescriptions uploaded by a customer.
-- Query Text:
-- Display prescriptions of the customer with Customer_ID = 3, showing doctor, hospital, and issue date.

SELECT pr.Prescription_ID,
       pr.Doctor_Name,
       pr.Hospital_Name,
       pr.Issue_Date
FROM   Prescription pr
JOIN   Customer     c ON c.Customer_ID = pr.Customer_ID
WHERE  c.Customer_ID = 3
ORDER  BY pr.Issue_Date DESC;


-- Q9. Show all medicines previously purchased by a customer.
-- Query Text:
-- List distinct medicines bought by 'Meera Patel' across all her orders.

SELECT DISTINCT m.Medicine_ID,
       m.Name          AS Medicine,
       m.Category,
       m.Dosage_Form
FROM   Order_Item oi
JOIN   Orders o  ON o.Order_ID    = oi.Order_ID
JOIN   Customer c  ON c.Customer_ID = o.Customer_ID
JOIN   Medicine m  ON m.Medicine_ID = oi.Medicine_ID
WHERE  c.Name = 'Meera Patel'
ORDER  BY m.Name;


-- Q10. Display reviews and ratings submitted by a customer.
-- Query Text:
-- Show all medicine reviews given by customer 'Aarav Sharma'.

SELECT m.Name AS Medicine,
       r.Rating,
       r.Comment
FROM   Review r
JOIN   Customer c ON c.Customer_ID = r.Customer_ID
JOIN   Medicine m ON m.Medicine_ID = r.Medicine_ID
WHERE  c.Name = 'Aarav Sharma'
ORDER  BY r.Rating DESC;


--  SECTION 3: SELLER (PHARMACY) QUERIES


-- Q11. Daily, weekly, and monthly sales summary for a pharmacy.
-- Query Text:
-- Generate a monthly sales summary for Pharmacy 'HealthPlus Pharmacy' showing total orders and total revenue per month.

SELECT TO_CHAR(o.Order_Date, 'YYYY-MM') AS Month,
       COUNT(o.Order_ID) AS Total_Orders,
       SUM(o.Total_Amount) AS Total_Revenue
FROM   Orders   o
JOIN   Pharmacy p ON p.Pharmacy_ID = o.Pharmacy_ID
WHERE  p.Name = 'HealthPlus Pharmacy'
GROUP  BY TO_CHAR(o.Order_Date, 'YYYY-MM')
ORDER  BY Month;


-- Q12. List medicines expiring within the next 90 days for a specific pharmacy.
-- Query Text:
-- Find batches in 'HealthPlus Pharmacy' that will expire within the next 90 days from today (2026-04-10).

SELECT m.Name AS Medicine,
       b.Batch_ID,
       b.Stock,
       b.Expiry_Date,
       (b.Expiry_Date - CURRENT_DATE) AS Days_To_Expiry
FROM   Batch b
JOIN   Medicine m ON m.Medicine_ID = b.Medicine_ID
JOIN   Pharmacy p ON p.Pharmacy_ID = b.Pharmacy_ID
WHERE  p.Name = 'HealthPlus Pharmacy'
  AND  b.Expiry_Date BETWEEN CURRENT_DATE AND CURRENT_DATE + INTERVAL '90 days'
ORDER  BY b.Expiry_Date;


-- Q13. Inventory report showing current stock levels for a pharmacy.
-- Query Text:
-- Show complete inventory (medicine-wise aggregated stock) for 'Apollo Medical Store'.

SELECT m.Medicine_ID,
       m.Name AS Medicine,
       m.Category,
       SUM(b.Stock) AS Total_Stock,
       MIN(b.Expiry_Date) AS Earliest_Expiry
FROM   Batch b
JOIN   Medicine m ON m.Medicine_ID = b.Medicine_ID
JOIN   Pharmacy p ON p.Pharmacy_ID = b.Pharmacy_ID
WHERE  p.Name = 'Apollo Medical Store'
GROUP  BY m.Medicine_ID, m.Name, m.Category
ORDER  BY m.Name;


-- Q14. Identify medicines with low stock (below a threshold) in a pharmacy.
-- Query Text:
-- List all medicines in any pharmacy where current batch stock has fallen below 50 units.

SELECT p.Name AS Pharmacy,
       m.Name AS Medicine,
       b.Batch_ID,
       b.Stock,
       b.Expiry_Date
FROM   Batch b
JOIN   Medicine m ON m.Medicine_ID = b.Medicine_ID
JOIN   Pharmacy p ON p.Pharmacy_ID = b.Pharmacy_ID
WHERE  b.Stock < 50
ORDER  BY b.Stock;


-- Q15. Date-wise sales register for a pharmacy.
-- Query Text:
-- Show a daily sales register for 'MediCare Central' listing each order date, order ID, customer name, and amount.

SELECT o.Order_Date,
       o.Order_ID,
       c.Name AS Customer,
       o.Status,
       o.Total_Amount
FROM   Orders o
JOIN   Pharmacy p ON p.Pharmacy_ID = o.Pharmacy_ID
JOIN   Customer c ON c.Customer_ID = o.Customer_ID
WHERE  p.Name = 'MediCare Central'
ORDER  BY o.Order_Date, o.Order_ID;


-- Q16. List customers who purchased medicines from a specific pharmacy.
-- Query Text:
-- Show distinct customers who have placed at least one order at 'MediCare Central', along with their contact info.

SELECT DISTINCT c.Customer_ID,
       c.Name,
       c.Phone,
       c.Email
FROM   Customer c
JOIN   Orders o  ON o.Customer_ID = c.Customer_ID
JOIN   Pharmacy p  ON p.Pharmacy_ID = o.Pharmacy_ID
WHERE  p.Name = 'MediCare Central'
ORDER  BY c.Name;


-- Q17. Supplier-wise medicine procurement records for a pharmacy.
-- Query Text:
-- Show all purchase transactions of 'HealthPlus Pharmacy' grouped by supplier, including total quantity and spend.

SELECT s.Name AS Supplier,
       COUNT(pu.Purchase_ID) AS Total_Purchases,
       SUM(pu.Quantity) AS Total_Quantity_Procured,
       SUM(pu.Quantity * b.Purchase_Price) AS Total_Spend
FROM   Purchase pu
JOIN   Pharmacy p ON p.Pharmacy_ID = pu.Pharmacy_ID
JOIN   Supplier s ON s.Supplier_ID = pu.Supplier_ID
JOIN   Batch    b ON b.Batch_ID    = pu.Batch_ID
WHERE  p.Name = 'HealthPlus Pharmacy'
GROUP  BY s.Name
ORDER  BY Total_Spend DESC;


-- Q18. Identify top-selling medicines in a pharmacy.
-- Query Text:
-- List the top 5 best-selling medicines (by quantity sold) in 'HealthPlus Pharmacy'.

SELECT m.Name AS Medicine,
       m.Category,
       SUM(oi.Quantity) AS Total_Qty_Sold,
       SUM(oi.Quantity * oi.Selling_Price) AS Revenue
FROM   Order_Item oi
JOIN   Orders o  ON o.Order_ID    = oi.Order_ID
JOIN   Medicine m  ON m.Medicine_ID = oi.Medicine_ID
JOIN   Pharmacy p  ON p.Pharmacy_ID = o.Pharmacy_ID
WHERE  p.Name = 'HealthPlus Pharmacy'
GROUP  BY m.Name, m.Category
ORDER  BY Total_Qty_Sold DESC
LIMIT  5;


--  SECTION 4: ADMIN QUERIES


-- Q19. Overall platform-wide sales summary (by month).
-- Query Text:
-- Show total orders and total revenue for the entire platform grouped by month, for all time.

SELECT TO_CHAR(Order_Date, 'YYYY-MM') AS Month,
       COUNT(Order_ID) AS Total_Orders,
       SUM(Total_Amount) AS Platform_Revenue
FROM   Orders
WHERE  Status <> 'Cancelled'
GROUP  BY TO_CHAR(Order_Date, 'YYYY-MM')
ORDER  BY Month;


-- Q20. Rank pharmacies by total revenue generated.
-- Query Text:
-- Rank all pharmacies from highest to lowest revenue.

SELECT RANK() OVER (ORDER BY SUM(o.Total_Amount) DESC) AS Rank,
       p.Name          AS Pharmacy,
       p.City,
       COUNT(o.Order_ID)         AS Total_Orders,
       SUM(o.Total_Amount)       AS Total_Revenue
FROM   Pharmacy p
LEFT JOIN Orders o ON o.Pharmacy_ID = p.Pharmacy_ID
GROUP  BY p.Pharmacy_ID, p.Name, p.City
ORDER  BY Total_Revenue DESC NULLS LAST;


-- Q21. Most frequently sold medicines across the platform.
-- Query Text:
-- List top 10 medicines by total units sold platform-wide.

SELECT m.Name AS Medicine,
       m.Category,
       m.Manufacturer,
       SUM(oi.Quantity) AS Total_Units_Sold
FROM   Order_Item oi
JOIN   Medicine   m ON m.Medicine_ID = oi.Medicine_ID
GROUP  BY m.Medicine_ID, m.Name, m.Category, m.Manufacturer
ORDER  BY Total_Units_Sold DESC
LIMIT  10;


-- Q22. Customer feedback (average rating) report for each pharmacy.
-- Query Text:
-- Show each pharmacy's average medicine rating based on reviews of medicines sold through that pharmacy.

SELECT p.Name AS Pharmacy,
       p.City,
       COUNT(r.Rating) AS Review_Count,
       ROUND(AVG(r.Rating)::NUMERIC, 2) AS Avg_Rating
FROM   Pharmacy p
JOIN   Orders o  ON o.Pharmacy_ID  = p.Pharmacy_ID
JOIN   Order_Item oi ON oi.Order_ID    = o.Order_ID
JOIN   Review r  ON r.Medicine_ID  = oi.Medicine_ID
                    AND r.Customer_ID  = o.Customer_ID
GROUP  BY p.Pharmacy_ID, p.Name, p.City
ORDER  BY Avg_Rating DESC;


-- Q23. Supplier distribution analytics : how many pharmacies each supplier supplies to and total medicines supplied.
-- Query Text:
-- For each supplier, show the number of distinct pharmacies supplied and total quantity of medicines delivered.

SELECT s.Name AS Supplier,
       COUNT(DISTINCT pu.Pharmacy_ID) AS Pharmacies_Supplied,
       COUNT(pu.Purchase_ID) AS Total_Transactions,
       SUM(pu.Quantity) AS Total_Quantity_Supplied
FROM   Supplier s
JOIN   Purchase pu ON pu.Supplier_ID = s.Supplier_ID
GROUP  BY s.Supplier_ID, s.Name
ORDER  BY Total_Quantity_Supplied DESC;


-- Q24. Pharmacies with highest inventory turnover. (Turnover = Units Sold / Average Stock)
-- Query Text:
-- Calculate inventory turnover ratio for each pharmacy to identify the most efficient ones.

WITH Sales AS (
    SELECT o.Pharmacy_ID,
           SUM(oi.Quantity) AS Units_Sold
    FROM   Order_Item oi
    JOIN   Orders     o ON o.Order_ID = oi.Order_ID
    GROUP  BY o.Pharmacy_ID
),
Inventory AS (
    SELECT Pharmacy_ID,
           SUM(Stock) AS Total_Stock
    FROM   Batch
    GROUP  BY Pharmacy_ID
)
SELECT p.Name AS Pharmacy,
       p.City,
       COALESCE(s.Units_Sold, 0) AS Units_Sold,
       COALESCE(i.Total_Stock, 0) AS Current_Stock,
       CASE
           WHEN COALESCE(i.Total_Stock, 0) = 0 THEN NULL
           ELSE ROUND(s.Units_Sold::NUMERIC / i.Total_Stock, 2)
       END                         AS Turnover_Ratio
FROM   Pharmacy p
LEFT JOIN Sales     s ON s.Pharmacy_ID = p.Pharmacy_ID
LEFT JOIN Inventory i ON i.Pharmacy_ID = p.Pharmacy_ID
ORDER  BY Turnover_Ratio DESC NULLS LAST;


-- Q25. Platform-wide average medicine rating leaderboard.
-- Query Text:
-- List all medicines with at least 2 reviews, ranked by average customer rating.

SELECT m.Name              AS Medicine,
       m.Category,
       m.Manufacturer,
       COUNT(r.Rating)     AS Review_Count,
       ROUND(AVG(r.Rating)::NUMERIC, 2) AS Avg_Rating
FROM   Medicine m
JOIN   Review r ON r.Medicine_ID = m.Medicine_ID
GROUP  BY m.Medicine_ID, m.Name, m.Category, m.Manufacturer
HAVING COUNT(r.Rating) >= 2
ORDER  BY Avg_Rating DESC, Review_Count DESC;


-- Q26. Find all orders that include a prescription medicine. (Antibiotic category requires prescription)
-- Query Text:
-- List orders where at least one ordered medicine is an Antibiotic, together with the customer's prescription info.

SELECT DISTINCT o.Order_ID,
       o.Order_Date,
       c.Name          AS Customer,
       pr.Doctor_Name,
       pr.Hospital_Name,
       pr.Issue_Date   AS Prescription_Date
FROM   Orders o
JOIN   Customer c  ON c.Customer_ID = o.Customer_ID
JOIN   Order_Item oi ON oi.Order_ID   = o.Order_ID
JOIN   Medicine m  ON m.Medicine_ID = oi.Medicine_ID
LEFT JOIN Prescription pr ON pr.Customer_ID = o.Customer_ID
WHERE  m.Category = 'Antibiotic'
ORDER  BY o.Order_Date DESC;


-- Q27. Total spend per customer (lifetime value).
-- Query Text:
-- Rank customers by their total spending on the platform.

SELECT c.Customer_ID,
       c.Name,
       c.Phone,
       COUNT(o.Order_ID) AS Total_Orders,
       SUM(o.Total_Amount) AS Lifetime_Spend
FROM   Customer c
JOIN   Orders o ON o.Customer_ID = c.Customer_ID
WHERE  o.Status <> 'Cancelled'
GROUP  BY c.Customer_ID, c.Name, c.Phone
ORDER  BY Lifetime_Spend DESC;
