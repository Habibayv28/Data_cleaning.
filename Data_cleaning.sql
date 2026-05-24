-- data cleaning 
 SELECT * 
 FROM layoffs;
 -- cleaning data in mulitple steps
 -- 1. Remove duplicates
 -- 2. Standardize data
 -- 3. Look for null or blank values 
 -- 4. Remove any unncessary colums / one should be careful when doing this 
 
 CREATE TABLE layoffs_staging
 LIKE layoffs ;
 
 SELECT *
 FROM layoffs_staging ;

 
 INSERT INTO layoffs_staging
 SELECT *
 FROM layoffs;
 
 -- removing duplicates 
 -- since we have no  unqiue identifier we can introduce something like ROWNUMBER AND partion by each and every column 
  
 SELECT *,
 ROW_NUMBER() OVER
 ( PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,`date`, stage, country, funds_raised_millions) As Row_num
 FROM layoffs_staging;
 -- Create a cte to help identify the duplicates 

 WITH duplicates_cte As
 (SELECT *,
 ROW_NUMBER() OVER
 ( PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,`date`, stage, country, funds_raised_millions) As Row_num
 FROM layoffs_staging
 )
 SELECT * 
 FROM duplicates_cte
 WHERE Row_num > 1;
  -- Mysql does not allow one to delete directly from the cte . so we create another staging table and delete the duplicate tables from there 
 CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
 
SELECT *
FROM layoffs_staging2;

INSERT INTO layoffs_staging2
 SELECT *,
 ROW_NUMBER() OVER
 ( PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,`date`, stage, country, funds_raised_millions) As Row_num
 FROM layoffs_staging
 ;
 
 DELETE
 FROM layoffs_staging2
 WHERE row_num > 1;
 
 
 SELECT *
 FROM layoffs_staging2
;
 
 -- standardization 
 -- fixing inconsitencies in your data 
 
 SELECT company, TRIM(company)
 FROM layoffs_staging2;
 
 UPDATE layoffs_staging2
 SET company = TRIM(company);
 
 
 SELECT  DISTINCT industry
 FROM layoffs_staging2
 ORDER BY 1;

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

SELECT distinct country
FROM layoffs_staging2
ORDER BY 1;

SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY 1;
-- doing the trailing to be able to remove the period from country so that we have standardized country names 

UPDATE layoffs_staging2
SET country =  TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%'; 

-- In order to do proper time series analysis we have to  change the dates to a date colum instead of a text column 

SELECT `date`,
STR_TO_DATE(`date`, '%m/%d/%Y') #this helps to convert the date column into a date instead of text colum and also format it how we want it
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2 
MODIFY COLUMN  `date` DATE; #reminder to only do this on a staging table and never the raw data 

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
OR industry = '';

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry ='';


SELECT *
FROM layoffs_staging2 
WHERE company = 'Carvana';

SELECT *
FROM layoffs_staging2 t1
JOIN  layoffs_staging2 t2
	ON t1.company= t2.company
    AND t1.location = t2.location
WHERE t1.industry IS NULL 
AND t2.industry IS NOT NULL;

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company 
SET t1.industry = t2.industry
WHERE t1.industry IS NULL 
AND t2.industry IS NOT NULL;

--  Removing rows and columns if we need too 
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

SELECT *
FROM layoffs_staging2
ORDER BY 1;
