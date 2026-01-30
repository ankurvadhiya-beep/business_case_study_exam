CREATE DATABASE SmartCityDB;
USE SmartCityDB;

CREATE TABLE SmartCityEnergy (
    MeterID VARCHAR(20),
    Zone VARCHAR(20),
    ConsumerType VARCHAR(20),
    Date DATE,
    EnergyConsumed_kWh INT,
    PeakUsage_kWh INT,
    OutageMinutes INT,
    MeterStatus VARCHAR(10),
    TariffRate DECIMAL(5,2)
);

SELECT * FROM SmartCityEnergy;

SELECT COUNT(*) FROM SmartCityEnergy;

SELECT * FROM SmartCityEnergy;

SELECT 
    Zone,
    SUM(EnergyConsumed_kWh) AS TotalEnergy,
    AVG(EnergyConsumed_kWh) AS AvgEnergy
FROM SmartCityEnergy
GROUP BY Zone;

SELECT 
    ConsumerType,
    SUM(EnergyConsumed_kWh) AS TotalEnergy
FROM SmartCityEnergy
GROUP BY ConsumerType
ORDER BY TotalEnergy DESC;  

SELECT 
    MONTH(Date) AS Month,
    SUM(EnergyConsumed_kWh) AS MonthlyEnergy
FROM SmartCityEnergy
GROUP BY MONTH(Date)
ORDER BY Month;

SELECT 
    Zone,
    AVG(EnergyConsumed_kWh * TariffRate) AS AvgCost
FROM SmartCityEnergy
GROUP BY Zone;    

SELECT 
    MeterID,
    SUM(OutageMinutes) AS TotalOutage
FROM SmartCityEnergy
GROUP BY MeterID
ORDER BY TotalOutage DESC
LIMIT 10;  

SELECT 
    CASE 
        WHEN DAYOFWEEK(Date) IN (1,7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS DayType,
    AVG(PeakUsage_kWh) AS AvgPeakUsage
FROM SmartCityEnergy
GROUP BY DayType;  

