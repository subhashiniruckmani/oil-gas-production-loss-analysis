USE OilGasDB;
GO

CREATE VIEW vw_MonthlyProduction AS
SELECT DATEFROMPARTS(YEAR(ProdDate), MONTH(ProdDate), 1) AS MonthStart,
       Asset,
       SUM(TargetBbl) AS TargetBbl,
       SUM(ActualBbl) AS ActualBbl,
       SUM(TargetBbl) - SUM(ActualBbl) AS LostBbl
FROM Production
GROUP BY DATEFROMPARTS(YEAR(ProdDate), MONTH(ProdDate), 1), Asset;
GO

CREATE PROCEDURE usp_LossBySource
    @Year INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT Category,
           Source,
           COUNT(*) AS Events,
           SUM(LostBarrels) AS LostBarrels
    FROM Losses
    WHERE LossDate >= DATEFROMPARTS(@Year, 1, 1)
      AND LossDate <  DATEFROMPARTS(@Year + 1, 1, 1)
    GROUP BY Category, Source
    ORDER BY LostBarrels DESC;
END;
GO

SELECT TOP (6) * FROM vw_MonthlyProduction ORDER BY MonthStart, Asset;
EXEC usp_LossBySource @Year = 2026;