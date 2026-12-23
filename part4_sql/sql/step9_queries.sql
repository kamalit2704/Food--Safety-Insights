-- STEP 9: SUBQUERIES AND CTEs

-- QUERY 1: SUBQUERY - INSPECTIONS ABOVE AVERAGE SCORE

        SELECT inspection_id, est_id, score_validated
        FROM inspections
        WHERE score_validated > (
            SELECT AVG(score_validated)
            FROM inspections
            WHERE score_validated IS NOT NULL
        )
        ORDER BY score_validated DESC
        LIMIT 10;
    

-- QUERY 2: SUBQUERY WITH IN - ESTABLISHMENTS WITH HIGH-SCORE INSPECTIONS

        SELECT est_id, name, borough
        FROM establishments
        WHERE est_id IN (
            SELECT est_id
            FROM inspections
            WHERE score_validated >= 50
        )
        LIMIT 10;
    

-- QUERY 3: SUBQUERY - INSPECTIONS WITH MORE THAN 10 VIOLATIONS

        SELECT inspection_id, est_id, violation_count
        FROM (
            SELECT inspection_id,
                   est_id,
                   COUNT(violation_id) AS violation_count
            FROM violations
            GROUP BY inspection_id, est_id
        )
        WHERE violation_count > 10
        ORDER BY violation_count DESC
        LIMIT 10;
    

-- QUERY 4: CTE - AVERAGE SCORE BY BOROUGH

        WITH BoroughScores AS (
            SELECT borough,
                   ROUND(AVG(score_validated), 2) AS average_score
            FROM inspections
            WHERE score_validated IS NOT NULL
            GROUP BY borough
        )
        SELECT borough, average_score
        FROM BoroughScores
        ORDER BY average_score DESC;
    

-- QUERY 5: CTE - RESTAURANTS WITH CRITICAL VIOLATIONS

        WITH CriticalViolations AS (
            SELECT est_id,
                   COUNT(*) AS critical_count
            FROM violations
            WHERE TRIM(critical_flag_normalized) = 'Critical'
            GROUP BY est_id
        )
        SELECT e.est_id,
               e.name,
               e.borough,
               c.critical_count
        FROM establishments AS e
        INNER JOIN CriticalViolations AS c
            ON e.est_id = c.est_id
        ORDER BY c.critical_count DESC
        LIMIT 10;
    

-- QUERY 6: MULTIPLE CTEs - RESTAURANT INSPECTION SUMMARY

        WITH InspectionSummary AS (
            SELECT est_id,
                   COUNT(*) AS total_inspections,
                   ROUND(AVG(score_validated), 2) AS average_score
            FROM inspections
            WHERE score_validated IS NOT NULL
            GROUP BY est_id
        ),
        ViolationSummary AS (
            SELECT est_id,
                   COUNT(*) AS total_violations
            FROM violations
            GROUP BY est_id
        )
        SELECT e.name,
               e.borough,
               i.total_inspections,
               i.average_score,
               COALESCE(v.total_violations, 0) AS total_violations
        FROM establishments AS e
        INNER JOIN InspectionSummary AS i
            ON e.est_id = i.est_id
        LEFT JOIN ViolationSummary AS v
            ON e.est_id = v.est_id
        ORDER BY i.average_score DESC
        LIMIT 10;
    

