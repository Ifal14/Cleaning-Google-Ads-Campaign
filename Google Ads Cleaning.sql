SELECT * FROM lat.adds ORDER BY ad_id ASC;
SELECT DISTINCT COUNT(ad_id) FROM lat.adds;

SELECT ad_id FROM lat.adds WHERE ad_id NOT LIKE 'A%';
SELECT DISTINCT clicks FROM lat.adds;

UPDATE lat.adds
SET campaign_name = 'Data Analytics Course';

SELECT clicks,impressions,"Cost", leads, conversions, conversion_rate, sale_amount FROM lat.adds WHERE clicks IS NULL;

UPDATE lat.adds
SET impressions = ROUND(impressions);


ALTER TABLE lat.adds ALTER COLUMN sale_amount TYPE decimal
USING sale_amount::decimal;

SELECT DISTINCT  FROM lat.adds;

UPDATE lat.adds
SET sale_amount = REPLACE(sale_amount,'$','');

SELECT 
	ad_date,
	CASE WHEN ad_date ~ '^\d{4}-\d{2}-\d{2}$' THEN TO_DATE(ad_date,'YYYY/MM/DD')
	WHEN ad_date ~ '^\d{2}-\d{2}-\d{4}$' THEN TO_DATE(ad_date,'DD/MM/YYYY')
	WHEN ad_date ~ '^\d{4}/\d{2}/\d{2}$' THEN TO_DATE(ad_date,'YYYY/MM/DD')
	ELSE NULL
	END AS date_new
FROM lat.adds;

UPDATE lat.adds
SET ad_date = CASE 
	WHEN ad_date ~ '^\d{4}-\d{2}-\d{2}$' THEN TO_DATE(ad_date,'YYYY/MM/DD')
	WHEN ad_date ~ '^\d{2}-\d{2}-\d{4}$' THEN TO_DATE(ad_date,'DD/MM/YYYY')
	WHEN ad_date ~ '^\d{4}/\d{2}/\d{2}$' THEN TO_DATE(ad_date,'YYYY/MM/DD')
	ELSE NULL
	END;
	
ALTER TABLE lat.adds ALTER COLUMN ad_date TYPE date
USING TO_DATE(ad_date, 'YYYY-MM-DD')::date;

SELECT DISTINCT device FROM lat.adds; 

UPDATE lat.adds
SET device = ;


SELECT device,
CASE 
WHEN device ILIKE 'MOBILE' THEN 'Mobile'
WHEN device ILIKE 'DESKTOP' THEN 'Desktop'
WHEN device ILIKE 'tablet' THEN 'Tablet'
ELSE device END
FROM lat.adds;

UPDATE lat.adds
SET device = CASE 
WHEN device ILIKE 'MOBILE' THEN 'Mobile'
WHEN device ILIKE 'DESKTOP' THEN 'Desktop'
WHEN device ILIKE 'tablet' THEN 'Tablet'
ELSE device END;

SELECT DISTINCT keyword FROM lat.adds

SELECT conversion_rate, ROUND(SUM(conversions/clicks),3) AS conversion_rate_new
FROM lat.adds
WHERE conversion_rate IS NULL
GROUP BY ad_id,conversion_rate;

UPDATE lat.adds a
SET conversion_rate = b.conversion_rate_new
FROM (
	SELECT ad_id, ROUND(SUM(conversions/clicks),3) AS conversion_rate_new
	FROM lat.adds
	GROUP BY ad_id
) b
WHERE a.ad_id = b.ad_id
AND conversion_rate IS NULL;
