USE AdventureWorks2022;
GO

CREATE OR ALTER VIEW Sales.vw_CustomerRFM
AS

WITH CustomerBase AS
(
    SELECT

        soh.CustomerID,

        MAX(soh.OrderDate) AS LastOrderDate,

        DATEDIFF
        (
            DAY,
            MAX(soh.OrderDate),
            (
                SELECT MAX(OrderDate)
                FROM Sales.SalesOrderHeader
            )
        ) AS Recency,

        COUNT(DISTINCT soh.SalesOrderID) AS Frequency,

        SUM(sod.LineTotal) AS Monetary

    FROM Sales.SalesOrderHeader soh

    INNER JOIN Sales.SalesOrderDetail sod
        ON soh.SalesOrderID = sod.SalesOrderID

    WHERE soh.CustomerID IS NOT NULL

    GROUP BY soh.CustomerID
),

RFMScore AS
(
    SELECT

        CustomerID,
        LastOrderDate,

        Recency,
        Frequency,
        Monetary,

        NTILE(5) OVER (ORDER BY Recency ASC) AS R_Score,

        NTILE(5) OVER (ORDER BY Frequency DESC) AS F_Score,

        NTILE(5) OVER (ORDER BY Monetary DESC) AS M_Score

    FROM CustomerBase
)

SELECT

    CustomerID,
    LastOrderDate,

    Recency,
    Frequency,
    Monetary,

    R_Score,
    F_Score,
    M_Score,

    CONCAT(R_Score, F_Score, M_Score) AS RFM_Code,

    CASE

        WHEN R_Score >= 4
         AND F_Score >= 4
         AND M_Score >= 4
            THEN 'High Value Customer'

        WHEN F_Score >= 4
         AND M_Score >= 3
            THEN 'Loyal Customer'

        WHEN R_Score <= 2
         AND F_Score <= 2
            THEN 'At Risk Customer'

        WHEN Frequency = 1
            THEN 'New Customer'

        ELSE 'Regular Customer'

    END AS CustomerSegment

FROM RFMScore;
GO