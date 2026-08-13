--encounters-- Average and total claim cost by encounter type (ambulatory, emergency, inpatient, etc.)
SELECT
    ENCOUNTERCLASS,
    COUNT(*) AS encounter_count,
    ROUND(AVG(TOTAL_CLAIM_COST), 2) AS avg_claim_cost,
    ROUND(SUM(TOTAL_CLAIM_COST), 2) AS total_claim_cost
FROM encounters
GROUP BY ENCOUNTERCLASS
ORDER BY total_claim_cost DESC;
