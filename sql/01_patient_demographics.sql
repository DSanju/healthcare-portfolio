-- Age (as of today) and gender breakdown of the patient population
SELECT
    GENDER,
    CASE
        WHEN age < 18 THEN '0-17'
        WHEN age < 35 THEN '18-34'
        WHEN age < 50 THEN '35-49'
        WHEN age < 65 THEN '50-64'
        ELSE '65+'
    END AS age_band,
    COUNT(*) AS patient_count
FROM (
    SELECT
        GENDER,
        CAST((julianday('now') - julianday(BIRTHDATE)) / 365.25 AS INT) AS age
    FROM patients
) sub
GROUP BY GENDER, age_band
ORDER BY GENDER, age_band;

SELECT 
	a.DESCRIPTION,
	CAST((julianday(a.STOP) - julianday(a.START)) AS INT) AS LENGTH_OF_STAY,
FROM encounters a
INNER JOIN
conditions b
ON a.id = b.ENCOUNTER
WHERE a.encounterclass = 'inpatient'; 

