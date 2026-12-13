CREATE DATABASE IF NOT EXISTS cybersecurity_analysis;
USE cybersecurity_analysis;

DROP TABLE IF EXISTS cybersecurity_threats;

CREATE TABLE cybersecurity_threats (
    Country VARCHAR(100),
    Year INT,
    Attack_ID VARCHAR(20),
    Target_Industry VARCHAR(100),
    Financial_Loss_Million_USD DECIMAL(12,2),
    Affected_Users BIGINT,
    Attack_Source VARCHAR(100),
    Security_Vulnerability_Type VARCHAR(100),
    Defense_Mechanism VARCHAR(100),
    Resolution_Time_Hours INT,
    Attack_Type VARCHAR(100)
);

SELECT COUNT(*) AS total_incidents
FROM cybersecurity_threats;

SELECT
    Country,
    ROUND(SUM(Financial_Loss_Million_USD), 2) AS total_financial_loss
FROM cybersecurity_threats
GROUP BY Country
ORDER BY total_financial_loss DESC;

SELECT
    Attack_Type,
    COUNT(*) AS total_attacks
FROM cybersecurity_threats
GROUP BY Attack_Type
ORDER BY total_attacks DESC;

SELECT
    Attack_Type,
    ROUND(SUM(Financial_Loss_Million_USD), 2) AS total_financial_loss
FROM cybersecurity_threats
GROUP BY Attack_Type
ORDER BY total_financial_loss DESC;

SELECT
    Year,
    COUNT(*) AS total_attacks
FROM cybersecurity_threats
GROUP BY Year
ORDER BY Year;

SELECT
    Year,
    SUM(Affected_Users) AS total_affected_users
FROM cybersecurity_threats
GROUP BY Year
ORDER BY Year;

SELECT
    Target_Industry,
    COUNT(*) AS total_attacks
FROM cybersecurity_threats
GROUP BY Target_Industry
ORDER BY total_attacks DESC;

SELECT
    Security_Vulnerability_Type,
    COUNT(*) AS total_attacks
FROM cybersecurity_threats
GROUP BY Security_Vulnerability_Type
ORDER BY total_attacks DESC;

SELECT
    Attack_Source,
    COUNT(*) AS total_attacks
FROM cybersecurity_threats
GROUP BY Attack_Source
ORDER BY total_attacks DESC;

SELECT
    Defense_Mechanism,
    COUNT(*) AS total_incidents
FROM cybersecurity_threats
GROUP BY Defense_Mechanism
ORDER BY total_incidents DESC;

SELECT
    Attack_Type,
    ROUND(AVG(Resolution_Time_Hours), 2) AS average_resolution_hours
FROM cybersecurity_threats
GROUP BY Attack_Type
ORDER BY average_resolution_hours DESC;

SELECT
    Attack_Source,
    ROUND(AVG(Financial_Loss_Million_USD), 2) AS average_financial_loss
FROM cybersecurity_threats
GROUP BY Attack_Source
ORDER BY average_financial_loss DESC;

SELECT
    Country,
    COUNT(*) AS total_attacks,
    SUM(Affected_Users) AS total_affected_users,
    ROUND(SUM(Financial_Loss_Million_USD), 2) AS total_financial_loss
FROM cybersecurity_threats
GROUP BY Country
ORDER BY total_attacks DESC
LIMIT 10;

SELECT
    Target_Industry,
    ROUND(AVG(Financial_Loss_Million_USD), 2) AS average_financial_loss,
    SUM(Affected_Users) AS total_affected_users
FROM cybersecurity_threats
GROUP BY Target_Industry
ORDER BY average_financial_loss DESC;
