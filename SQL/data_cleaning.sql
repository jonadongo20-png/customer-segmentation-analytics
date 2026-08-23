-- 1. Create Staging Table Structure
-- Duplicates the schema of the raw table to create a safe working environment.
CREATE TABLE customer_segmentation_staging LIKE customer_segmentation_raw;

-- 2. Populate Staging Table
-- Copies all raw data into the staging table to preserve original source data.
INSERT INTO customer_segmentation_staging
SELECT * FROM customer_segmentation_raw;

-- 3. Deduplicate Records
-- Identifies and deletes duplicate customer entries based on key attributes, keeping only the earliest record (row_num = 1).
WITH DuplicateCTE AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY first_name, last_name, email, country, job_title 
               ORDER BY id
           ) AS row_num
    FROM customer_segmentation_staging
)
DELETE FROM customer_segmentation_staging
WHERE id IN (
    SELECT id FROM DuplicateCTE WHERE row_num > 1
);

-- 4. Standardise Text Formatting
-- Cleans whitespace, converts names to Title Case, and standardises emails to lowercase.
UPDATE customer_segmentation_staging
SET 
    first_name = TRIM(CONCAT(UPPER(SUBSTRING(first_name, 1, 1)), LOWER(SUBSTRING(first_name, 2)))),
    last_name = TRIM(CONCAT(UPPER(SUBSTRING(last_name, 1, 1)), LOWER(SUBSTRING(last_name, 2)))),
    email = LOWER(TRIM(email)),
    country = TRIM(country),
    department = TRIM(department),
    gender = TRIM(gender);

-- 5. Add Domain Attribute Column
-- Extends table schema to store extracted email domain names for segment analysis.
ALTER TABLE customer_segmentation_staging 
ADD COLUMN email_domain VARCHAR(255);

-- 6. Extract Email Domains
-- Isolates and populates the domain portion following the '@' symbol from customer emails.
UPDATE customer_segmentation_staging
SET email_domain = SUBSTRING_INDEX(email, '@', -1);

-- 7. Impute Missing Department Values
-- Replaces missing or blank department entries with a default 'Unassigned' label.
UPDATE customer_segmentation_staging
SET department = 'Unassigned'
WHERE department IS NULL OR department = '';

-- 8. Impute Missing Skill Values
-- Replaces missing or blank LinkedIn skill entries with a default 'Not Specified' label.
UPDATE customer_segmentation_staging
SET linkedin_skill = 'Not Specified'
WHERE linkedin_skill IS NULL OR linkedin_skill = '';

-- 9. Clean Up Temporary Columns
-- Removes any temporary deduplication tracking column if present in the schema.
ALTER TABLE customer_segmentation_staging
DROP COLUMN row_num;

-- 10. Promote to Final Cleaned Table
-- Renames the cleaned staging table to signify its readiness for analytics production.
RENAME TABLE customer_segmentation_staging TO customer_segmentation_cleaned;

-- 11. Final Verification
-- Returns the total record count of the fully processed dataset to confirm integrity.
SELECT COUNT(*) FROM customer_segmentation_cleaned;
