-- Cost outliers — encounters with TOTAL_CLAIM_COST more than 
-- 2 standard deviations above the mean for their ENCOUNTERCLASS. 
-- What do these encounters have in common?
-- PART 1: TOTAL distribution by ENCOUNTERCLASS 

SELECT 
	ENCOUNTERCLASS, 
	COUNT(*) AS total_encounters 
FROM encounters 
GROUP BY ENCOUNTERCLASS 
ORDER BY ENCOUNTERCLASS;

--PART 2: Cost Outliers: encounters with TOTAL_CLAIM_COST more than 2 standard deviations above the mean for their ENCOUNTERCLASS.
SELECT
	a.ID, 
	a.ENCOUNTERCLASS, 
	a.DESCRIPTION,
	a.TOTAL_CLAIM_COST,
	b.AVG_COST_2SDPLUS
FROM encounters a
INNER JOIN
	(SELECT 
		ENCOUNTERCLASS,
		ROUND(avg(TOTAL_CLAIM_COST), 2) + 2 * ROUND(sqrt(avg(TOTAL_CLAIM_COST * TOTAL_CLAIM_COST) - avg(TOTAL_CLAIM_COST) * avg(TOTAL_CLAIM_COST)), 2) AS AVG_COST_2SDPLUS
	FROM encounters
	GROUP BY ENCOUNTERCLASS
	ORDER BY ENCOUNTERCLASS) b
ON a.ENCOUNTERCLASS = b.ENCOUNTERCLASS
WHERE a.TOTAL_CLAIM_COST > b.AVG_COST_2SDPLUS
ORDER BY ID;
