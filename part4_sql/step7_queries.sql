-- STEP 7: AGGREGATE FUNCTIONS AND GROUPING

-- QUERY 1: COUNT - TOTAL NUMBER OF ESTABLISHMENTS

        SELECT COUNT(*) AS total_establishments
        FROM establishments;
    

-- QUERY 2: GROUP BY - ESTABLISHMENTS BY BOROUGH

        SELECT borough,
               COUNT(*) AS restaurant_count
        FROM establishments
        GROUP BY borough
        ORDER BY restaurant_count DESC;
    

-- QUERY 3: AVG - AVERAGE INSPECTION SCORE BY BOROUGH

        SELECT borough,
               ROUND(AVG(score_validated), 2) AS average_score
        FROM inspections
        WHERE score_validated IS NOT NULL
        GROUP BY borough
        ORDER BY average_score DESC;
    

-- QUERY 4: MIN AND MAX - INSPECTION SCORE RANGE

        SELECT MIN(score_validated) AS minimum_score,
               MAX(score_validated) AS maximum_score
        FROM inspections
        WHERE score_validated IS NOT NULL;
    

-- QUERY 5: SUM AND COUNT - VIOLATIONS BY CATEGORY

        SELECT category,
               COUNT(*) AS total_violations,
               SUM(CASE
                   WHEN critical_flag_normalized = '1' THEN 1
                   ELSE 0
               END) AS critical_violations
        FROM violations
        GROUP BY category
        ORDER BY total_violations DESC;
    

-- QUERY 6: HAVING - BOROUGHS WITH AT LEAST 1000 ESTABLISHMENTS

        SELECT borough,
               COUNT(*) AS restaurant_count
        FROM establishments
        GROUP BY borough
        HAVING COUNT(*) >= 1000
        ORDER BY restaurant_count DESC;
    

