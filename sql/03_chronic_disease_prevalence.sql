-- Chronic disease prevalence — top 10 most common conditions in conditions, 
--and how prevalence differs by age band / gender (join to patients).
--PART 1: Top 10 most common conditions
SELECT 
	CODE, 
	DESCRIPTION, 
	COUNT(DISTINCT PATIENT) AS PREVALENCE
FROM conditions
WHERE DESCRIPTION LIKE '%(disorder)%'
GROUP BY CODE, DESCRIPTION
ORDER BY PREVALENCE DESC
LIMIT 10;

--PART 2: Prevalence by age band and gender
SELECT
    GENDER,
    CASE
        WHEN age < 18 THEN '0-17'
        WHEN age < 35 THEN '18-34'
        WHEN age < 50 THEN '35-49'
        WHEN age < 65 THEN '50-64'
        ELSE '65+'
    END AS age_band,
	CODE,
	DESCRIPTION,
    COUNT(DISTINCT PATIENT) AS PREVALENCE
FROM (
	SELECT 
		b.PATIENT,
		a.GENDER,
		CAST((julianday(b.first_encounter_day) - julianday(a.BIRTHDATE)) / 365.25 AS INT) AS age,
		b.CODE,
		b.DESCRIPTION	
	FROM (
		SELECT 
			ID,
			GENDER,
			BIRTHDATE
		FROM patients
	) a
	INNER JOIN
		(SELECT 
			PATIENT,
			CODE,
			DESCRIPTION,
			min(START) AS first_encounter_day
	FROM conditions 
	WHERE CODE IN
		(SELECT CODE
		 FROM conditions
		 WHERE DESCRIPTION LIKE '%(disorder)%'
		 GROUP BY CODE, DESCRIPTION
		 ORDER BY COUNT(DISTINCT PATIENT) DESC
		 LIMIT 10)
	GROUP BY PATIENT, CODE, DESCRIPTION
	ORDER BY PATIENT, CODE, DESCRIPTION 
	) b
	ON a.ID = b.PATIENT)
GROUP BY GENDER, age_band, CODE, DESCRIPTION 
ORDER BY GENDER, age_band, CODE, DESCRIPTION;
