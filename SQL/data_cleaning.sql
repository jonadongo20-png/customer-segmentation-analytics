
CREATE TABLE customer_segmentation_staging LIKE customer_segmentation_raw;

INSERT INTO customer_segmentation_staging
SELECT * FROM customer_segmentation_raw;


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


UPDATE customer_segmentation_staging
SET 
    first_name = TRIM(CONCAT(UPPER(SUBSTRING(first_name, 1, 1)), LOWER(SUBSTRING(first_name, 2)))),
    last_name = TRIM(CONCAT(UPPER(SUBSTRING(last_name, 1, 1)), LOWER(SUBSTRING(last_name, 2)))),
    email = LOWER(TRIM(email)),
    country = TRIM(country),
    department = TRIM(department),
    gender = TRIM(gender);


ALTER TABLE customer_segmentation_staging 
ADD COLUMN email_domain VARCHAR(255);

UPDATE customer_segmentation_staging
SET email_domain = SUBSTRING_INDEX(email, '@', -1);


UPDATE customer_segmentation_staging
SET department = 'Unassigned'
WHERE department IS NULL OR department = '';

UPDATE customer_segmentation_staging
SET linkedin_skill = 'Not Specified'
WHERE linkedin_skill IS NULL OR linkedin_skill = '';

ALTER TABLE customer_segmentation_staging
DROP COLUMN row_num;

RENAME TABLE customer_segmentation_staging TO customer_segmentation_cleaned;

SELECT COUNT(*) FROM customer_segmentation_cleaned;
