-- EXPLORATORY DATA ANALYTICS PROJECT

SELECT *
FROM layoffs_staging2;

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY total_laid_off;

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

SELECT  MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

SELECT company, AVG(percentage_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- ROLLING total
SELECT SUBSTRING(`date`, 6,2) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY `MONTH`;
-- NOTE THAT THE ABOVE STATEMENT WILL GIVE JUST TH MONTHS OF EACH YEAR AND THIS IS NOT A GREAT WAY TO DO ROLLING SUM, BETTER FOR US TO DO IT USING THE YEAR
SELECT SUBSTRING(`date`, 1,7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY `MONTH`
ORDER BY 1 ASC;
-- THE ABOVE EXAMPLE WILL GIVE US THE MONTH AND THE YEAR, WHICH IS GOOD
-- TO GET RID OF A NULL WHILE DOING SUBSTRING, USE:
SELECT SUBSTRING(`date`, 1,7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC;

-- NOW LET'S DIVE INTO THE ACTUAL ROLLING TOTAL. WE WILL DO IT WITH A CTE

WITH ROLLING_TOTAL AS
(
SELECT SUBSTRING(`date`, 1,7) AS `YEAR_MONTH`, SUM(total_laid_off) AS total_sacked
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1,7) IS NOT NULL
GROUP BY `YEAR_MONTH`
ORDER BY 1 ASC
)
SELECT `YEAR_MONTH`, total_sacked, SUM(total_sacked) OVER(ORDER BY `YEAR_MONTH`) AS rolling_total
FROM Rolling_total;

-- LET'S SEE THE TOTAL LAID OFF BY COMPANY FOR EACH YEAR
SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
;

SELECT company,YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC
;
-- LET'S SAY WE WANT TO RANK WHICH YEAR MOST EMPLOYEES WERE LAID OFF
-- LET'S SAY WE WANT THE HIGHEST LAYED OFF BY COMPANY SHOULD BE RANKED NUMBER 1 GOING BY THE YEAR THEY LAYED OFF MOST PEOPLE

WITH Company_year(company, years, total_laid_off) AS
	(
    SELECT company,YEAR(`date`), SUM(total_laid_off)
	FROM layoffs_staging2
	GROUP BY company, YEAR(`date`)
	
    )
SELECT *
FROM Company_year;

-- we want to partition by the year and then rank based off how many laid off for each year so we get to see which company laid off the most people each year
WITH Company_year(company, years, total_laid_off) AS
	(
    SELECT company,YEAR(`date`), SUM(total_laid_off)
	FROM layoffs_staging2
	GROUP BY company, YEAR(`date`)
	
    )
SELECT *, DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
FROM Company_year
WHERE years IS NOT NULL
ORDER BY ranking ASC;

-- lets filter just the top 5 companies

WITH Company_year(company, years, total_laid_off) AS
	(
    SELECT company,YEAR(`date`), SUM(total_laid_off)
	FROM layoffs_staging2
	GROUP BY company, YEAR(`date`)
	
    ), Company_year_rank AS
(SELECT *, DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
FROM Company_year
WHERE years IS NOT NULL)
SELECT *
FROM Company_year_rank
WHERE ranking <=5;