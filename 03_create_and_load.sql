CREATE DATABASE OilGasDB;
GO
USE OilGasDB;
GO

CREATE TABLE Production (
    ProdDate DATE NOT NULL,
    Asset VARCHAR(30) NOT NULL,
    TargetBbl INT NOT NULL,
    ActualBbl INT NOT NULL,
    PRIMARY KEY (ProdDate, Asset)
);

CREATE TABLE Losses (
    LossDate DATE NOT NULL,
    Asset VARCHAR(30) NOT NULL,
    Category VARCHAR(20) NOT NULL,
    Source VARCHAR(40) NOT NULL,
    LostBarrels INT NOT NULL,
    FOREIGN KEY (LossDate, Asset) REFERENCES Production(ProdDate, Asset)
);
GO

BULK INSERT Production
FROM 'E:\Github\oil and gas\production_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2);

BULK INSERT Losses
FROM 'E:\Github\oil and gas\losses.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2);

SELECT (SELECT COUNT(*) FROM Production) AS ProductionRows,
       (SELECT COUNT(*) FROM Losses) AS LossRows;