-- updating the existing table 
use council_spending;
START TRANSACTION;

UPDATE rejected_data r
INNER JOIN rejected_council_staging s
    ON r.transaction_id = s.transaction_id
SET r.council_name = TRIM(s.council_name)
WHERE r.audit_run_id = 2
AND r.council_name IS NULL;

-- ROLLBACK;
-- SET @previous_safe_updates = @@SESSION.sql_safe_updates;
-- SET SESSION sql_safe_updates = 0;

UPDATE review_data r
INNER JOIN review_council_staging s
    ON r.transaction_id = s.transaction_id
SET r.council_name = TRIM(s.council_name)
WHERE r.audit_run_id = 2
AND r.council_name IS NULL;

-- loading data into temp staging table 
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/rejected_council_spend.csv'
INTO TABLE rejected_council_staging
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    transaction_id,
    @skip_date,
    council_name,
    @skip_department,
    @skip_category,
    @skip_supplier,
    @skip_description,
    @skip_actual,
    @skip_budget,
    @skip_type,
    @skip_status,
    @skip_method,
    @skip_funding,
    @skip_currency,
    @skip_reason
);

SHOW WARNINGS;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/review_council_spend.csv'
INTO TABLE review_council_staging
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    transaction_id,
    @skip_date,
    council_name,
    @skip_department,
    @skip_category,
    @skip_supplier,
    @skip_description,
    @skip_actual,
    @skip_budget,
    @skip_type,
    @skip_status,
    @skip_method,
    @skip_funding,
    @skip_currency,
    @skip_reason
);

SHOW WARNINGS;

SELECT
    COUNT(*) AS total_count,
    COUNT(DISTINCT transaction_id) AS unique_count,
    COUNT(NULLIF(TRIM(council_name), '')) AS council_count
FROM rejected_council_staging;

SELECT
    COUNT(*) AS total_count,
    COUNT(DISTINCT transaction_id) AS unique_count,
    COUNT(NULLIF(TRIM(council_name), '')) AS council_count
FROM review_council_staging;

-- validating transaction_id
SELECT
    COUNT(*) AS matched_count,
    COUNT(DISTINCT r.transaction_id) AS unique_matched_count
FROM rejected_data r
INNER JOIN rejected_council_staging s
    ON r.transaction_id = s.transaction_id
WHERE r.audit_run_id = @run_id;

SELECT
    COUNT(*) AS matched_count,
    COUNT(DISTINCT r.transaction_id) AS unique_matched_count
FROM review_data r
INNER JOIN review_council_staging s
    ON r.transaction_id = s.transaction_id
WHERE r.audit_run_id = @run_id;

-- validating the updated records 
SELECT
    COUNT(*) AS total_count,
    COUNT(council_name) AS populated_council_count
FROM rejected_data
WHERE audit_run_id = @run_id;

SELECT
    COUNT(*) AS total_count,
    COUNT(council_name) AS populated_council_count
FROM review_data
WHERE audit_run_id = @run_id;

-- COMMIT;

-- SET SESSION sql_safe_updates = @previous_safe_updates;

-- Modifying existing table 
ALTER TABLE rejected_data
ADD COLUMN council_name VARCHAR(255)
AFTER transaction_id;

ALTER TABLE review_data
ADD COLUMN council_name VARCHAR(255)
AFTER transaction_id;

USE council_spending;

ALTER TABLE accepted_data
ADD COLUMN is_high_value TINYINT;

ALTER TABLE accepted_data_import
ADD COLUMN is_high_value TINYINT;

ALTER TABLE rejected_data
ADD COLUMN source_row_number INT;

ALTER TABLE review_data
ADD COLUMN source_row_number INT;