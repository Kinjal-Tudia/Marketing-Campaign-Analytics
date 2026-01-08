CREATE DATABASE marketing_analysis;
USE marketing_analysis;

CREATE TABLE marketing_campaign (
    campaign_id INT,
    channel VARCHAR(50),
    impressions INT,
    clicks INT,
    conversions INT,
    cost DECIMAL(10,2),
    revenue DECIMAL(10,2)
);

SHOW TABLES;

INSERT INTO marketing_campaign VALUES
(1,'Google Ads',10000,500,40,2000,3500),
(2,'Facebook Ads',8000,420,35,1800,3000),
(3,'Instagram',6000,300,20,1200,2000),
(4,'Email',4000,250,30,500,1800);

SELECT * FROM marketing_campaign;

SELECT channel,
AVG((revenue - cost)/cost) AS avg_roi
FROM marketing_campaign
GROUP BY channel
ORDER BY avg_roi DESC;



