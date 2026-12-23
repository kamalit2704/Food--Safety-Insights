-- STEP 6: BASIC SQL QUERIES

-- QUERY 1: SELECT - DISPLAY FIRST FIVE ESTABLISHMENTS

        SELECT *
        FROM establishments
        LIMIT 5;
    

-- QUERY 2: WHERE - FILTER ESTABLISHMENTS BY BOROUGH

        SELECT est_id, name, borough, cuisine
        FROM establishments
        WHERE borough IS NOT NULL
        LIMIT 10;
    

-- QUERY 3: ORDER BY - HIGHEST INSPECTION SCORES

        SELECT inspection_id, est_id, score_validated
        FROM inspections
        WHERE score_validated IS NOT NULL
        ORDER BY score_validated DESC
        LIMIT 10;
    

-- QUERY 4: LIMIT - DISPLAY TEN INSPECTION RECORDS

        SELECT inspection_id, est_id, inspection_date, score
        FROM inspections
        LIMIT 10;
    

-- QUERY 5: DISTINCT - FIND UNIQUE BOROUGHS

        SELECT DISTINCT borough
        FROM establishments
        ORDER BY borough;
    

-- QUERY 6: COLUMN ALIASES - RENAME OUTPUT COLUMNS

        SELECT
            est_id AS establishment_id,
            name AS restaurant_name,
            borough AS location,
            cuisine AS cuisine_type
        FROM establishments
        LIMIT 10;
    

