-- EXPLORATORY

-- company ranking (most laid off)
SELECT * 
FROM layoffs_staging2
ORDER BY company;

WITH Company_year AS(
SELECT company, YEAR(`date`) AS layoff_year, SUM(total_laid_off) AS total
FROM layoffs_staging2
WHERE `date` IS NOT NULL
GROUP BY company,  YEAR(`date`)
),
Company_Ranking AS (
SELECT company, layoff_year, total, DENSE_RANK()OVER (PARTITION BY layoff_year
ORDER BY total DESC) AS ranking
FROM company_year
)
SELECT *
FROM company_ranking
WHERE ranking <=5
ORDER BY layoff_year;


-- top funds raised


WITH Company_funds AS(
SELECT company, YEAR(`date`) AS funding_year, SUM(funds_raised_millions) AS total_funds_raised
FROM layoffs_staging2
WHERE `date` IS NOT NULL
AND funds_raised_millions IS NOT NULL
GROUP BY company, funding_year
),
Fund_Ranking AS (
SELECT company, funding_year, total_funds_raised, DENSE_RANK()OVER (PARTITION BY funding_year
ORDER BY total_funds_raised DESC) AS ranking
FROM company_funds
)
SELECT *
FROM Fund_Ranking
WHERE ranking <=5
ORDER BY funding_year;