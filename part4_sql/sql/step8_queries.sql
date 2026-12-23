-- STEP 8: SQL JOINS

-- QUERY 1: INNER JOIN - ESTABLISHMENTS AND INSPECTIONS

        SELECT
            e.est_id,
            e.name,
            e.borough,
            i.inspection_id,
            i.inspection_date,
            i.score_validated
        FROM establishments AS e
        INNER JOIN inspections AS i
            ON e.est_id = i.est_id
        LIMIT 10;
    

-- QUERY 2: LEFT JOIN - ALL ESTABLISHMENTS AND THEIR INSPECTIONS

        SELECT
            e.est_id,
            e.name,
            COUNT(i.inspection_id) AS inspection_count
        FROM establishments AS e
        LEFT JOIN inspections AS i
            ON e.est_id = i.est_id
        GROUP BY e.est_id, e.name
        ORDER BY inspection_count DESC
        LIMIT 10;
    

-- QUERY 3: LEFT JOIN - INSPECTIONS AND VIOLATIONS

        SELECT
            i.inspection_id,
            i.est_id,
            i.score_validated,
            COUNT(v.violation_id) AS violation_count
        FROM inspections AS i
        LEFT JOIN violations AS v
            ON i.inspection_id = v.inspection_id
        GROUP BY i.inspection_id, i.est_id, i.score_validated
        ORDER BY violation_count DESC
        LIMIT 10;
    

-- QUERY 4: LEFT JOIN - VIOLATIONS AND VIOLATION CODES

        SELECT
            v.violation_id,
            v.code_normalized,
            vc.description,
            vc.category,
            v.critical_flag_normalized
        FROM violations AS v
        LEFT JOIN violation_codes AS vc
            ON v.code_normalized = vc.violation_code
        LIMIT 10;
    

-- QUERY 5: MULTIPLE JOINS - RESTAURANT INSPECTION AND VIOLATION DETAILS

        SELECT
            e.name,
            e.borough,
            i.inspection_id,
            i.inspection_date,
            i.score_validated,
            COUNT(v.violation_id) AS violation_count
        FROM establishments AS e
        INNER JOIN inspections AS i
            ON e.est_id = i.est_id
        LEFT JOIN violations AS v
            ON i.inspection_id = v.inspection_id
        GROUP BY
            e.name,
            e.borough,
            i.inspection_id,
            i.inspection_date,
            i.score_validated
        ORDER BY violation_count DESC
        LIMIT 10;
    

