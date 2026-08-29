USE AdventureWorks2022;
GO

CREATE OR ALTER PROCEDURE Sales.usp_GetCustomerRFM
AS
BEGIN

    SET NOCOUNT ON;

    SELECT

        CustomerID,
        LastOrderDate,

        Recency,
        Frequency,
        Monetary,

        R_Score,
        F_Score,
        M_Score,

        RFM_Code,

        CustomerSegment

    FROM Sales.vw_CustomerRFM

    ORDER BY Monetary DESC;

END;
GO

--EXECUTION

EXEC Sales.usp_GetCustomerRFM;
GO