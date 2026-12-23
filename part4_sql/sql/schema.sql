

CREATE TABLE IF NOT EXISTS establishments (
    est_id TEXT PRIMARY KEY,
    name TEXT,
    address TEXT,
    borough TEXT,
    zip_code TEXT,
    cuisine TEXT,
    group_outlets INTEGER,
    permit_date TEXT,
    zip_code_original TEXT,
    zip_code_validated TEXT
);

CREATE TABLE IF NOT EXISTS inspections (
    inspection_id TEXT PRIMARY KEY,
    est_id TEXT NOT NULL,
    inspection_date TEXT,
    inspection_type TEXT,
    action TEXT,
    score REAL,
    grade TEXT,
    score_validated REAL,
    inspection_date_original TEXT,
    inspection_date_validated TEXT,
    borough TEXT,
    cuisine TEXT,
    zip_code_validated TEXT,
    FOREIGN KEY (est_id)
        REFERENCES establishments(est_id)
);

CREATE TABLE IF NOT EXISTS violation_codes (
    violation_code TEXT PRIMARY KEY,
    description TEXT,
    category TEXT,
    is_critical TEXT,
    points REAL
);

CREATE TABLE IF NOT EXISTS violations (
    violation_id TEXT PRIMARY KEY,
    inspection_id TEXT NOT NULL,
    violation_code_x TEXT,
    critical_flag TEXT,
    critical_flag_normalized TEXT,
    code_normalized TEXT,
    lookup_critical TEXT,
    est_id TEXT,
    inspection_date_validated TEXT,
    score_validated REAL,
    violation_code_y TEXT,
    description TEXT,
    category TEXT,
    is_critical TEXT,
    points REAL,
    code_merge_status TEXT,
    FOREIGN KEY (inspection_id)
        REFERENCES inspections(inspection_id)
);

