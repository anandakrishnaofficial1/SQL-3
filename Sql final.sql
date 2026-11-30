USE ecomm;

SELECT
    c.PreferredOrderCat,
    COUNT(*) AS Total_Customers,
    SUM(c.Churn) AS Churned_Customers,
    ROUND(SUM(c.Churn) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM ecomm.customer_churn c
GROUP BY c.PreferredOrderCat
ORDER BY Churn_Rate DESC;
SELECT
    COLUMN_NAME,
    HEX(COLUMN_NAME),
    LENGTH(COLUMN_NAME)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'ecomm'
AND TABLE_NAME = 'customer_churn'
ORDER BY ORDINAL_POSITION;
SELECT
    PreferedOrderCat,
    COUNT(*) AS Total_Customers,
    SUM(Churn) AS Churned_Customers,
    ROUND(SUM(Churn) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM ecomm.customer_churn
GROUP BY PreferedOrderCat
ORDER BY Churn_Rate DESC;
SELECT
    SatisfactionScore,
    COUNT(*) AS Total_Customers,
    SUM(Churn) AS Churned_Customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM ecomm.customer_churn
GROUP BY SatisfactionScore
ORDER BY SatisfactionScore;
SELECT
    COUNT(*) AS Total_Customers,
    SUM(Churn) AS Churned_Customers,
    COUNT(*) - SUM(Churn) AS Retained_Customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*), 2
    ) AS Overall_Churn_Rate
FROM ecomm.customer_churn;
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Tenure IS NULL) AS Missing_Tenure,
    SUM(PreferredLoginDevice IS NULL) AS Missing_LoginDevice,
    SUM(CityTier IS NULL) AS Missing_CityTier,
    SUM(WarehouseToHome IS NULL) AS Missing_Distance,
    SUM(PreferredPaymentMode IS NULL) AS Missing_PaymentMode,
    SUM(SatisfactionScore IS NULL) AS Missing_Satisfaction
FROM ecomm.customer_churn;
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Gender IS NULL) AS Missing_Gender,
    SUM(HourSpendOnApp IS NULL) AS Missing_AppHours,
    SUM(NumberOfDeviceRegistered IS NULL) AS Missing_Devices,
    SUM(MaritalStatus IS NULL) AS Missing_MaritalStatus,
    SUM(NumberOfAddress IS NULL) AS Missing_Address,
    SUM(Complain IS NULL) AS Missing_Complaints,
    SUM(OrderAmountHikeFromlastYear IS NULL) AS Missing_OrderHike,
    SUM(CouponUsed IS NULL) AS Missing_Coupon,
    SUM(OrderCount IS NULL) AS Missing_OrderCount,
    SUM(DaySinceLastOrder IS NULL) AS Missing_LastOrder,
    SUM(CashbackAmount IS NULL) AS Missing_Cashback
FROM ecomm.customer_churn;
SELECT
    CustomerID,
    Tenure,
    WarehouseToHome,
    HourSpendOnApp,
    OrderAmountHikeFromlastYear,
    CouponUsed,
    OrderCount,
    DaySinceLastOrder
FROM ecomm.customer_churn
WHERE
    Tenure IS NULL
    OR WarehouseToHome IS NULL
    OR HourSpendOnApp IS NULL
    OR OrderAmountHikeFromlastYear IS NULL
    OR CouponUsed IS NULL
    OR OrderCount IS NULL
    OR DaySinceLastOrder IS NULL
LIMIT 20;
SELECT
    COUNT(*) AS Total_Customers,
    SUM(
        Tenure IS NULL
        OR WarehouseToHome IS NULL
        OR HourSpendOnApp IS NULL
        OR OrderAmountHikeFromlastYear IS NULL
        OR CouponUsed IS NULL
        OR OrderCount IS NULL
        OR DaySinceLastOrder IS NULL
    ) AS Customers_With_Missing_Values,
    ROUND(
        SUM(
            Tenure IS NULL
            OR WarehouseToHome IS NULL
            OR HourSpendOnApp IS NULL
            OR OrderAmountHikeFromlastYear IS NULL
            OR CouponUsed IS NULL
            OR OrderCount IS NULL
            OR DaySinceLastOrder IS NULL
        ) * 100.0 / COUNT(*), 2
    ) AS Missing_Customer_Percentage
FROM ecomm.customer_churn;
CREATE TABLE ecomm.customer_churn_work
LIKE ecomm.customer_churn;

INSERT INTO ecomm.customer_churn_work
SELECT *
FROM ecomm.customer_churn;
CREATE TABLE ecomm.customer_churn_work
LIKE ecomm.customer_churn;
INSERT INTO ecomm.customer_churn_work
SELECT *
FROM ecomm.customer_churn;
SELECT COUNT(*)
FROM ecomm.customer_churn_work;
UPDATE ecomm.customer_churn_work
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

UPDATE ecomm.customer_churn_work
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';
SET SQL_SAFE_UPDATES = 0;
UPDATE ecomm.customer_churn_work
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

UPDATE ecomm.customer_churn_work
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';
SELECT
    PreferredLoginDevice,
    COUNT(*) AS Total
FROM ecomm.customer_churn_work
GROUP BY PreferredLoginDevice;

SELECT
    PreferedOrderCat,
    COUNT(*) AS Total
FROM ecomm.customer_churn_work
GROUP BY PreferedOrderCat;
UPDATE ecomm.customer_churn_work
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE ecomm.customer_churn_work
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';
SELECT PreferredPaymentMode, COUNT(*) AS Total
FROM ecomm.customer_churn_work
GROUP BY PreferredPaymentMode;
ALTER TABLE ecomm.customer_churn_work
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;

ALTER TABLE ecomm.customer_churn_work
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;
ALTER TABLE ecomm.customer_churn_work
ADD COLUMN ComplaintReceived VARCHAR(5),
ADD COLUMN ChurnStatus VARCHAR(10);
UPDATE ecomm.customer_churn_work
SET ComplaintReceived =
    CASE
        WHEN Complain = 1 THEN 'Yes'
        ELSE 'No'
    END;

UPDATE ecomm.customer_churn_work
SET ChurnStatus =
    CASE
        WHEN Churn = 1 THEN 'Churned'
        ELSE 'Active'
    END;
    SELECT
    ComplaintReceived,
    ChurnStatus,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY ComplaintReceived, ChurnStatus;
ALTER TABLE ecomm.customer_churn_work
DROP COLUMN Churn,
DROP COLUMN Complain;
DESCRIBE ecomm.customer_churn_work;
SELECT
    ChurnStatus,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY ChurnStatus;
SELECT
    ROUND(AVG(Tenure), 2) AS Average_Tenure,
    ROUND(SUM(CashbackAmount), 2) AS Total_Cashback
FROM ecomm.customer_churn_work
WHERE ChurnStatus = 'Churned';
SELECT
    ROUND(
        SUM(CASE
            WHEN ComplaintReceived = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Complaint_Percentage
FROM ecomm.customer_churn_work
WHERE ChurnStatus = 'Churned';
SELECT
    ChurnStatus,
    ComplaintReceived,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY ChurnStatus, ComplaintReceived;
UPDATE ecomm.customer_churn_work w
JOIN ecomm.customer_churn c
ON w.CustomerID = c.CustomerID
SET w.ComplaintReceived =
    CASE
        WHEN c.Complain = 1 THEN 'Yes'
        ELSE 'No'
    END;
    SELECT
    ChurnStatus,
    ComplaintReceived,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY ChurnStatus, ComplaintReceived;
SELECT
    ROUND(
        SUM(CASE
            WHEN ComplaintReceived = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Complaint_Percentage
FROM ecomm.customer_churn_work
WHERE ChurnStatus = 'Churned';
SELECT
    CityTier,
    COUNT(*) AS Churned_Customers
FROM ecomm.customer_churn_work
WHERE ChurnStatus = 'Churned'
AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY Churned_Customers DESC;
SELECT
    CityTier,
    COUNT(*) AS Churned_Customers
FROM ecomm.customer_churn_work
WHERE ChurnStatus = 'Churned'
AND PreferedOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY Churned_Customers DESC;
SELECT
    PreferredPaymentMode,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY Total_Customers DESC;
SELECT
    SUM(OrderAmountHikeFromlastYear) AS Total_Order_Hike
FROM ecomm.customer_churn_work
WHERE MaritalStatus = 'Single'
AND PreferedOrderCat = 'Mobile Phone';
SELECT
    ROUND(AVG(NumberOfDeviceRegistered), 2)
    AS Average_Devices
FROM ecomm.customer_churn_work
WHERE PreferredPaymentMode = 'UPI';
SELECT
    CityTier,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY CityTier
ORDER BY Total_Customers DESC;
SELECT
    Gender,
    SUM(CouponUsed) AS Total_Coupons_Used
FROM ecomm.customer_churn_work
GROUP BY Gender
ORDER BY Total_Coupons_Used DESC;
SELECT
    PreferredOrderCat,
    COUNT(*) AS Total_Customers,
    MAX(HoursSpentOnApp) AS Maximum_Hours
FROM ecomm.customer_churn_work
GROUP BY PreferredOrderCat
ORDER BY Total_Customers DESC;
SELECT
    PreferedOrderCat,
    COUNT(*) AS Total_Customers,
    MAX(HoursSpentOnApp) AS Maximum_Hours
FROM ecomm.customer_churn_work
GROUP BY PreferedOrderCat
ORDER BY Total_Customers DESC;
SELECT
    SUM(OrderCount) AS Total_Order_Count
FROM ecomm.customer_churn_work
WHERE PreferredPaymentMode = 'Credit Card'
AND SatisfactionScore = (
    SELECT MAX(SatisfactionScore)
    FROM ecomm.customer_churn_work
);
SELECT
    ROUND(AVG(SatisfactionScore), 2) AS Average_Satisfaction
FROM ecomm.customer_churn_work
WHERE ComplaintReceived = 'Yes';
SELECT DISTINCT
    PreferedOrderCat
FROM ecomm.customer_churn_work
WHERE CouponUsed > 5;
SELECT
    PreferedOrderCat,
    ROUND(AVG(CashbackAmount), 2) AS Average_Cashback
FROM ecomm.customer_churn_work
GROUP BY PreferedOrderCat
ORDER BY Average_Cashback DESC
LIMIT 3;
SELECT
    PreferredPaymentMode,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY PreferredPaymentMode
HAVING AVG(Tenure) = 10
AND SUM(OrderCount) > 500;
SELECT
    PreferredPaymentMode,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
WHERE Tenure = 10
AND OrderCount > 500
GROUP BY PreferredPaymentMode;
SELECT
    PreferredPaymentMode,
    ROUND(AVG(Tenure), 2) AS Average_Tenure,
    SUM(OrderCount) AS Total_Orders
FROM ecomm.customer_churn_work
GROUP BY PreferredPaymentMode
ORDER BY Total_Orders DESC;
SELECT
    PreferredPaymentMode,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
WHERE Tenure = 10
AND OrderCount > 500
GROUP BY PreferredPaymentMode;
SELECT
    ChurnStatus,
    ROUND(AVG(SatisfactionScore), 2) AS Average_Satisfaction,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY ChurnStatus;
SELECT
    ChurnStatus,
    ROUND(AVG(CashbackAmount), 2) AS Average_Cashback,
    COUNT(*) AS Total_Customers
FROM ecomm.customer_churn_work
GROUP BY ChurnStatus;
SELECT
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY Gender;
SELECT
    CityTier,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY CityTier
ORDER BY Churn_Percentage DESC;
SELECT
    PreferredPaymentMode,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY PreferredPaymentMode
ORDER BY Churn_Percentage DESC;
SELECT
    ChurnStatus,
    ROUND(AVG(Tenure), 2) AS Average_Tenure,
    MIN(Tenure) AS Minimum_Tenure,
    MAX(Tenure) AS Maximum_Tenure
FROM ecomm.customer_churn_work
GROUP BY ChurnStatus;
SELECT
    Age,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY Age
ORDER BY Churn_Percentage DESC;
DESCRIBE ecomm.customer_churn_work;
SELECT
    Tenure,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY Tenure
ORDER BY Churn_Percentage DESC;
SELECT
    PreferredLoginDevice,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY PreferredLoginDevice
ORDER BY Churn_Percentage DESC;
SELECT
    MaritalStatus,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY MaritalStatus
ORDER BY Churn_Percentage DESC;
SELECT
    PreferredOrderCat,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY PreferredOrderCat
ORDER BY Churn_Percentage DESC;
SHOW COLUMNS FROM ecomm.customer_churn_work;
SELECT
    PreferredOrderCat,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY PreferredOrderCat
ORDER BY Churn_Percentage DESC;
SELECT *
FROM ecomm.customer_churn_work
LIMIT 1;
SELECT
    PreferedOrderCat,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY PreferedOrderCat
ORDER BY Churn_Percentage DESC;
SELECT
    WarehouseToHome,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY WarehouseToHome
ORDER BY Churn_Percentage DESC;
SELECT
    HoursSpentOnApp,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY HoursSpentOnApp
ORDER BY Churn_Percentage DESC;
SELECT
    NumberOfDeviceRegistered,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY NumberOfDeviceRegistered
ORDER BY Churn_Percentage DESC;
SELECT
    SatisfactionScore,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY SatisfactionScore
ORDER BY Churn_Percentage DESC;
SELECT
    CASE
        WHEN Tenure <= 3 THEN 'New Customers (0-3)'
        WHEN Tenure <= 12 THEN 'Medium Customers (4-12)'
        ELSE 'Long-term Customers (13+)'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN ChurnStatus = 'Churned' THEN 1
        ELSE 0
    END) AS Churned_Customers,
    ROUND(
        SUM(CASE
            WHEN ChurnStatus = 'Churned' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Percentage
FROM ecomm.customer_churn_work
GROUP BY Tenure_Group
ORDER BY Churn_Percentage DESC;