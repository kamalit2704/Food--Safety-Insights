-- STEP 11: FINAL FOOD SAFETY SQL ANALYSIS

-- QUERY 1: TOP 10 RESTAURANTS WITH CRITICAL VIOLATIONS

        SELECT
            e.est_id,
            e.name,
            e.borough,
            COUNT(*) AS critical_violations
        FROM establishments AS e
        INNER JOIN violations AS v
            ON e.est_id = v.est_id
        WHERE TRIM(v.critical_flag_normalized) = 'Critical'
        GROUP BY e.est_id, e.name, e.borough
        ORDER BY critical_violations DESC
        LIMIT 10;
    

-- QUERY 2: AVERAGE INSPECTION SCORE BY BOROUGH

        SELECT
            borough,
            COUNT(*) AS total_inspections,
            ROUND(AVG(score_validated), 2) AS average_score
        FROM inspections
        WHERE score_validated IS NOT NULL
        GROUP BY borough
        ORDER BY average_score DESC;
    

-- QUERY 3: RESTAURANTS REQUIRING FURTHER REVIEW

        SELECT
            e.est_id,
            e.name,
            e.borough,
            COUNT(i.inspection_id) AS total_inspections,
            ROUND(AVG(i.score_validated), 2) AS average_score
        FROM establishments AS e
        INNER JOIN inspections AS i
            ON e.est_id = i.est_id
        WHERE i.score_validated IS NOT NULL
        GROUP BY e.est_id, e.name, e.borough
        HAVING AVG(i.score_validated) >= 28
           AND COUNT(i.inspection_id) >= 2
        ORDER BY average_score DESC
        LIMIT 10;
    

-- QUERY 4: PREVIOUS AND CURRENT INSPECTION SCORE COMPARISON

        WITH ScoreChanges AS (
            SELECT
                est_id,
                inspection_id,
                inspection_date,
                score_validated,
                LAG(score_validated) OVER (
                    PARTITION BY est_id
                    ORDER BY inspection_date, inspection_id
                ) AS previous_score
            FROM inspections
            WHERE score_validated IS NOT NULL
        )
        SELECT
            est_id,
            inspection_id,
            inspection_date,
            previous_score,
            score_validated AS current_score,
            ROUND(score_validated - previous_score, 2) AS score_difference,
            CASE
                WHEN score_validated < previous_score THEN 'Score Decreased'
                WHEN score_validated > previous_score THEN 'Score Increased'
                ELSE 'No Change'
            END AS score_status
        FROM ScoreChanges
        WHERE previous_score IS NOT NULL
        ORDER BY inspection_date DESC, inspection_id DESC
        LIMIT 20;
    

-- QUERY 5: VIOLATION CATEGORY ANALYSIS

        SELECT
            COALESCE(category, 'Unknown') AS violation_category,
            COUNT(*) AS total_violations,
            SUM(
                CASE
                    WHEN TRIM(critical_flag_normalized) = 'Critical'
                    THEN 1
                    ELSE 0
                END
            ) AS critical_violations
        FROM violations
        GROUP BY COALESCE(category, 'Unknown')
        ORDER BY total_violations DESC;
    

-- QUERY 6: OVERALL FOOD SAFETY SUMMARY

        SELECT
            (SELECT COUNT(*) FROM establishments)
                AS total_establishments,

            (SELECT COUNT(*) FROM inspections)
                AS total_inspections,

            (SELECT COUNT(*) FROM violations)
                AS total_violations,

            (SELECT COUNT(*)
             FROM violations
             WHERE TRIM(critical_flag_normalized) = 'Critical')
                AS total_critical_violations,

            (SELECT ROUND(AVG(score_validated), 2)
             FROM inspections
             WHERE score_validated IS NOT NULL)
                AS average_inspection_score,

            (SELECT MIN(score_validated)
             FROM inspections
             WHERE score_validated IS NOT NULL)
                AS minimum_inspection_score,

            (SELECT MAX(score_validated)
             FROM inspections
             WHERE score_validated IS NOT NULL)
                AS maximum_inspection_score;
    

