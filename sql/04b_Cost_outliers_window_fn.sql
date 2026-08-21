-- Cost outliers — encounters with TOTAL_CLAIM_COST more than 
-- 2 standard deviations above the mean for their ENCOUNTERCLASS. 
-- What do these encounters have in common?
--Alternate approach using window functions instead of a subquery join

SELECT
    ID,
    ENCOUNTERCLASS,
    DESCRIPTION,
    TOTAL_CLAIM_COST,
    AVG_COST_2SDPLUS
FROM (
    SELECT
        ID,
        ENCOUNTERCLASS,
        DESCRIPTION,
        TOTAL_CLAIM_COST,
        ROUND(
            AVG(TOTAL_CLAIM_COST) OVER (PARTITION BY ENCOUNTERCLASS)
            + 2 * sqrt(
                AVG(TOTAL_CLAIM_COST * TOTAL_CLAIM_COST) OVER (PARTITION BY ENCOUNTERCLASS)
                - AVG(TOTAL_CLAIM_COST) OVER (PARTITION BY ENCOUNTERCLASS)
                  * AVG(TOTAL_CLAIM_COST) OVER (PARTITION BY ENCOUNTERCLASS)
            ), 2
        ) AS AVG_COST_2SDPLUS
    FROM encounters
)
WHERE TOTAL_CLAIM_COST > AVG_COST_2SDPLUS
ORDER BY ID;