USE AdventureWorks2022;
GO

--CUSTOMER SEGMENT ANALYSIS
SELECT

    CustomerSegment,

    COUNT(*) AS TotalCustomers,

    AVG(Monetary) AS AverageMonetaryValue,

    MIN(Monetary) AS MinimumSpent,

    MAX(Monetary) AS MaximumSpent

FROM Sales.vw_CustomerRFM

GROUP BY CustomerSegment

ORDER BY AverageMonetaryValue DESC;
GO


 -- TOP HIGH VALUE CUSTOMERS

SELECT TOP 10

    CustomerID,

    Frequency,

    Monetary,

    CustomerSegment

FROM Sales.vw_CustomerRFM

WHERE CustomerSegment = 'High Value Customer'

ORDER BY Monetary DESC;
GO


-- AT RISK CUSTOMERS
SELECT

    CustomerID,

    Recency,

    Frequency,

    Monetary,

    CustomerSegment

FROM Sales.vw_CustomerRFM

WHERE CustomerSegment = 'At Risk Customer'

ORDER BY Recency DESC;
GO


-- NEW CUSTOMERS


SELECT

    CustomerID,

    LastOrderDate,

    Monetary,

    CustomerSegment

FROM Sales.vw_CustomerRFM

WHERE CustomerSegment = 'New Customer'

ORDER BY LastOrderDate DESC;
GO


 -- LOYAL CUSTOMERS


SELECT

    CustomerID,

    Frequency,

    Monetary,

    CustomerSegment

FROM Sales.vw_CustomerRFM

WHERE CustomerSegment = 'Loyal Customer'

ORDER BY Frequency DESC;
GO


--AVERAGE RFM VALUES


SELECT

    AVG(Recency) AS AvgRecency,

    AVG(Frequency) AS AvgFrequency,

    AVG(Monetary) AS AvgMonetary

FROM Sales.vw_CustomerRFM;
GO


-- CUSTOMER COUNT BY RFM SCORE


SELECT

    RFM_Code,

    COUNT(*) AS CustomerCount

FROM Sales.vw_CustomerRFM

GROUP BY RFM_Code

ORDER BY CustomerCount DESC;
GO


-- TOP 5 HIGHEST MONETARY CUSTOMERS


SELECT TOP 5

    CustomerID,

    Monetary,

    RFM_Code,

    CustomerSegment

FROM Sales.vw_CustomerRFM

ORDER BY Monetary DESC;
GO


-- LOW VALUE CUSTOMERS


SELECT

    CustomerID,

    Recency,

    Frequency,

    Monetary

FROM Sales.vw_CustomerRFM

WHERE CustomerSegment = 'Regular Customer'

ORDER BY Monetary ASC;
GO


-- SEGMENT PERCENTAGE


SELECT

    CustomerSegment,

    FORMAT
    (
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        '0.##'
    ) AS SegmentPercentage

FROM Sales.vw_CustomerRFM

GROUP BY CustomerSegment;
GO