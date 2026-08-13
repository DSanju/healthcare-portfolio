-- Length of stay — for encounterclass = 'inpatient', compute STOP - START and look at the distribution. 
-- Which conditions (join conditions on ENCOUNTER) are associated with the longest stays?
-- Part 1: Creating the list of encounters with average longest days and excluding cases with more than 90 days length of stay
SELECT 
	DESCRIPTION,
	CONDITION_DESCRIPTION,
	ROUND(SUM(LENGTH_OF_STAY)/COUNT(CONDITION_DESCRIPTION),2) AS AVG_STAY,
	COUNT(DESCRIPTION) AS number_of_encounters
	FROM
		(SELECT 
			a.id,
			a.DESCRIPTION,
			b.DESCRIPTION AS CONDITION_DESCRIPTION,
			CAST((julianday(a.STOP) - julianday(a.START)) AS INT) AS LENGTH_OF_STAY
		FROM encounters a
		INNER JOIN
		conditions b
		ON a.id = b.ENCOUNTER
		WHERE a.encounterclass = 'inpatient'
		AND CAST((julianday(a.STOP) - julianday(a.START)) AS INT) < 90)
GROUP BY DESCRIPTION, CONDITION_DESCRIPTION 
ORDER BY AVG_STAY DESC;

--Part 2: Creating the list of encounters with longest days: filtered 
SELECT
	a.DESCRIPTION,
	b.DESCRIPTION AS CONDITION_DESCRIPTION,
	CAST((julianday(a.STOP) - julianday(a.START)) AS INT) AS LENGTH_OF_STAY
FROM encounters a
INNER JOIN
conditions b
ON a.id = b.ENCOUNTER
WHERE a.encounterclass = 'inpatient'
AND CAST((julianday(a.STOP) - julianday(a.START)) AS INT) < 90
ORDER BY CAST((julianday(a.STOP) - julianday(a.START)) AS INT) DESC;
	




