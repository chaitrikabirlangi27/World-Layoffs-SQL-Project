/* ============================================================
WORLD LAYOFFS - EXPLORATORY DATA ANALYSIS (EDA)

Author: Chaitrika Birlangi
Tool: MySQL Workbench

Objective:
Analyze the cleaned World Layoffs dataset to identify:

Companies with the highest layoffs
Industries most affected
Countries most affected
Yearly and monthly layoff trends
Top companies by layoffs each year

============================================================ */


SELECT  * from layoffs_staging2;

-- ============================================================
-- OVERVIEW OF LAYOFF DATA
-- ============================================================

-- Find the maximum layoffs and layoff percentage

select max(total_laid_off),max(percentage_laid_off)
from layoffs_staging2;

-- ============================================================
-- COMPANIES WITH 100% WORKFORCE LAYOFFS
-- ============================================================

-- Identify companies that laid off 100% of employees

select * from layoffs_staging2
where percentage_laid_off=1
order by funds_raised_millions desc;

-- ============================================================
-- COMPANY-WISE LAYOFF ANALYSIS
-- ============================================================

-- Total layoffs by company

select company,sum(total_laid_off)
from layoffs_staging2
group by company
order by 2 desc;

-- ============================================================
-- DATE RANGE ANALYSIS
-- ============================================================

-- Find the earliest and latest layoff records

select min(`date`),max(`date`)
from layoffs_staging2;

-- ============================================================
-- COUNTRY-WISE LAYOFF ANALYSIS
-- ============================================================

select country,sum(total_laid_off)
from layoffs_staging2
group by country
order by 2 desc;

-- ============================================================
-- INDUSTRY-WISE LAYOFF ANALYSIS
-- ============================================================

select industry,sum(total_laid_off)
from layoffs_staging2
group by industry
order by 2 desc;

-- ============================================================
-- YEARLY LAYOFF TREND
-- ============================================================

select year(`date`),sum(total_laid_off)
from layoffs_staging2
group by year(`date`)
order by 2 desc;

-- ============================================================
-- COMPANY STAGE ANALYSIS
-- ============================================================

select stage,sum(total_laid_off)
from layoffs_staging2
group by stage
order by 2 desc;

-- ============================================================
-- MONTHLY LAYOFF TREND
-- ============================================================

select substring(`date`,1,7) as `month`,sum(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7)  is not null
group by `month`
order by 1 asc;

-- ============================================================
-- ROLLING TOTAL OF LAYOFFS
-- ============================================================

with total_off_cte as
(
select substring(`date`,1,7) as `month`,sum(total_laid_off) as total_off 
from layoffs_staging2
where substring(`date`,1,7)  is not null
group by `month`
order by 1 asc
)
select `month`,total_off,
sum(total_off) over( order by `month`) as rolling_total
from  total_off_cte;

-- ============================================================
-- COMPANY LAYOFFS BY YEAR
-- ============================================================

select company,year(`date`),sum(total_laid_off) as total_off
from layoffs_staging2
group by company,year(`date`)
order by 3 desc;

-- ============================================================
-- TOP COMPANIES BY LAYOFFS EACH YEAR
-- ============================================================

with company_year(company,years,total_laid_off) as
(
select company,year(`date`),sum(total_laid_off) as total_off
from layoffs_staging2
group by company,year(`date`)
),company_year_rank as 
(
select *,
dense_rank() over (partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null
order by ranking asc
)
select * from company_year_rank
where ranking>1 ;

/* ============================================================
KEY ANALYSES COMPLETED

✓ Company-wise layoffs
✓ Country-wise layoffs
✓ Industry-wise layoffs
✓ Yearly trends
✓ Monthly trends
✓ Rolling totals
✓ Top companies by year

============================================================ */


