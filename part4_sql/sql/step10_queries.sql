-- STEP 10: SQL WINDOW FUNCTIONS

-- QUERY 1: ROW_NUMBER - NUMBER INSPECTIONS FOR EACH RESTAURANT

        SELECT
            est_id,
            inspection_id,
            inspection_date,
            score_validated,
            ROW_NUMBER() OVER (
                PARTITION BY est_id
                ORDER BY inspection_date, inspection_id
            ) AS inspection_number
        FROM inspections
        ORDER BY est_id, inspection_date, inspection_id
        LIMIT 10;
    

-- QUERY 2: RANK - RANK INSPECTIONS BY SCORE

        SELECT
            inspection_id,
            est_id,
            score_validated,
            RANK() OVER (
                ORDER BY score_validated DESC
            ) AS score_rank
        FROM inspections
        WHERE score_validated IS NOT NULL
        ORDER BY score_rank
        LIMIT 10;
    

-- QUERY 3: DENSE_RANK - RANK RESTAURANTS WITHIN EACH BOROUGH

        WITH RestaurantScores AS (
            SELECT
                e.est_id,
                e.name,
                e.borough,
                AVG(i.score_validated) AS average_score
            FROM establishments AS e
            INNER JOIN inspections AS i
                ON e.est_id = i.est_id
            WHERE i.score_validated IS NOT NULL
            GROUP BY e.est_id, e.name, e.borough
        )
        SELECT
            name,
            borough,
            ROUND(average_score, 2) AS average_score,
            DENSE_RANK() OVER (
                PARTITION BY borough
                ORDER BY average_score DESC
            ) AS borough_rank
        FROM RestaurantScores
        ORDER BY borough, borough_rank
        LIMIT 15;
    

-- QUERY 4: LAG - PREVIOUS INSPECTION SCORE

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
        ORDER BY est_id, inspection_date, inspection_id
        LIMIT 15;
    

-- QUERY 5: LEAD - NEXT INSPECTION SCORE

        SELECT
            est_id,
            inspection_id,
            inspection_date,
            score_validated,
            LEAD(score_validated) OVER (
                PARTITION BY est_id
                ORDER BY inspection_date, inspection_id
            ) AS next_score
        FROM inspections
        WHERE score_validated IS NOT NULL
        ORDER BY est_id, inspection_date, inspection_id
        LIMIT 15;
    

-- QUERY 6: PARTITION BY - AVERAGE SCORE FOR EACH RESTAURANT

        SELECT
            est_id,
            inspection_id,
            score_validated,
            ROUND(
                AVG(score_validated) OVER (
                    PARTITION BY est_id
                ), 2
            ) AS restaurant_average_score
        FROM inspections
        WHERE score_validated IS NOT NULL
        ORDER BY est_id, inspection_date, inspection_id
        LIMIT 15;
    

