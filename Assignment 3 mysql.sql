show databases;
USE ecomm;
SET SQL_SAFE_UPDATES = 0;
SET warehouse = (SELECT ROUND(AVG(WarehouseToHome)) FROM customer_churn);
SET hours     = (SELECT ROUND(AVG(HourSpendOnApp)) FROM customer_churn);
SET hike      = (SELECT ROUND(AVG(OrderAmountHikeFromlastYear)) FROM customer_churn);
SET days      = (SELECT ROUND(AVG(DaySinceLastOrder)) FROM customer_churn);

SELECT warehouse, hours, hike, days;
UPDATE customer_churn SET WarehouseToHome = warehouse WHERE WarehouseToHome IS NULL;
UPDATE customer_churn SET HourSpendOnApp = hours WHERE HourSpendOnApp IS NULL;
UPDATE customer_churn SET OrderAmountHikeFromlastYear = hike WHERE OrderAmountHikeFromlastYear IS NULL;
UPDATE customer_churn SET DaySinceLastOrder = days WHERE DaySinceLastOrder IS NULL;

SET tenure = (SELECT Tenure FROM customer_churn WHERE Tenure IS NOT NULL
               GROUP BY Tenure ORDER BY COUNT DESC LIMIT 1);
SET coupon = (SELECT CouponUsed FROM customer_churn WHERE CouponUsed IS NOT NULL
               GROUP BY CouponUsed ORDER BY COUNT DESC LIMIT 1);
SET orders = (SELECT OrderCount FROM customer_churn WHERE OrderCount IS NOT NULL
               GROUP BY OrderCount ORDER BY COUNT DESC LIMIT 1);

UPDATE customer_churn SET Tenure = tenure WHERE Tenure IS NULL;
UPDATE customer_churn SET CouponUsed = coupon WHERE CouponUsed IS NULL;
UPDATE customer_churn SET OrderCount = orders WHERE OrderCount IS NULL;

SELECT WarehouseToHome
FROM customer_churn
WHERE WarehouseToHome > 100;
DELETE FROM customer_churn
WHERE WarehouseToHome > 100;
UPDATE customer_churn SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';
UPDATE customer_churn SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';
UPDATE customer_churn SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

ALTER TABLE customer_churn
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;
ALTER TABLE customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;

USE ecomm;
ALTER TABLE customer_churn
ADD COLUMN ComplaintReceived VARCHAR(100);
UPDATE customer_churn
SET ComplaintReceived = IF(Complain = 1, 'Yes', 'No');

ALTER TABLE customer_churn
ADD COLUMN ChurnStatus VARCHAR(100);
UPDATE customer_churn
SET ChurnStatus = IF(Churn = 1, 'Churned', 'Active');

ALTER TABLE customer_churn
DROP COLUMN Churn,
DROP COLUMN Complain;
 
SELECT ChurnStatus, COUNT(*) AS customer_count
FROM customer_churn
GROUP BY ChurnStatus;
USE ecomm;
SELECT ROUND(AVG(Tenure) AS average_tenure,
       SUM(CashbackAmount))AS total_cashback
FROM customer_churn
WHERE ChurnStatus = 'Churned';

USE ecomm;
SELECT ROUND(SUM(ComplaintReceived = 'Yes') * 100 / COUNT(*))
       AS complaint_percentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';

USE ecomm;
SELECT CityTier, COUNT(*) AS churned_count
FROM customer_churn
WHERE ChurnStatus = 'Churned'
AND PreferredOrderCat = 'Laptop & Accessory';

USE ecomm;
SELECT PreferredPaymentMode, COUNT(*) AS customer_count
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode;

USE ecomm;
SELECT SUM(OrderAmountHikeFromlastYear) AS total_order_hike
FROM customer_churn
WHERE MaritalStatus = 'Single'
AND PreferedOrderCat = 'Mobile Phone';

SELECT ROUND(AVG(NumberOfDeviceRegistered)) AS average_devices
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';

SELECT CityTier, COUNT(*) AS customer_count
FROM customer_churn
GROUP BY CityTier;

SELECT Gender, SUM(CouponUsed) AS total_coupons
FROM customer_churn
GROUP BY Gender;

USE ecomm;
SELECT PreferredOrderCat,
       COUNT(*) AS customer_count,
       MAX(HoursSpentOnApp) AS max_hours
FROM customer_churn
GROUP BY PreferredOrderCat;

SELECT SUM(OrderCount) AS total_order_count
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
  AND SatisfactionScore = (SELECT MAX(SatisfactionScore) FROM customer_churn);
  
SELECT ROUND(AVG(SatisfactionScore), 2) AS average_satisfaction
FROM customer_churn
WHERE Complain = 1;

USE ecomm;
SELECT DISTINCT PreferedOrderCat
FROM customer_churn
WHERE CouponUsed > 5;

USE ecomm;

SELECT PreferedOrderCat,
       ROUND(AVG(CashbackAmount), 2) AS average_cashback
FROM customer_churn
GROUP BY PreferedOrderCat
ORDER BY average_cashback DESC;

SELECT PreferredPaymentMode,
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING ROUND(AVG(Tenure)) = 10
   AND SUM(OrderCount) > 500;
   
USE ecomm;

SELECT CASE
           WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
           WHEN WarehouseToHome <= 10 THEN 'Close Distance'
           WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
           ELSE 'Far Distance')
FROM customer_churn
GROUP BY distance_category, ChurnStatus
ORDER BY distance_category, ChurnStatus;

USE ecomm;

SELECT CustomerID
FROM customer_churn
WHERE MaritalStatus = 'Married'
  AND CityTier = 1
  AND OrderCount > (SELECT AVG(OrderCount) FROM customer_churn);

USE ecomm;

CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount INT
);

INSERT INTO customer_returns VALUES
(1001, 50022, '2023-01-01', 2130),
(1002, 50316, '2023-01-23', 2000),
(1003, 51099, '2023-02-14', 2290),
(1004, 52321, '2023-03-08', 2510),
(1005, 52928, '2023-03-20', 3000),
(1006, 53749, '2023-04-17', 1740),
(1007, 54206, '2023-04-21', 3250),
(1008, 54838, '2023-04-30', 1990);











