
/* ============================================================
   WORLD LAYOFFS DATA CLEANING PROJECT
   Author: Chaitrika Birlangi
   Tool: MySQL Workbench

   Objective:
   Clean the World Layoffs dataset by:
   1. Removing duplicate records
   2. Standardizing inconsistent data
   3. Handling null and blank values
   4. Removing unnecessary rows and columns

============================================================ */
 select * from layoffs;
 
 -- ============================================================
-- STEP 1: REMOVE DUPLICATE RECORDS
-- ============================================================

-- Create a staging table to preserve the raw dataset

create table layoffs_staging
like layoffs;

-- Verify staging table structure

select * from layoffs_staging;

-- Copy data from original table into staging table

insert layoffs_staging
select * from layoffs;

-- Identify duplicate records using ROW_NUMBER()

select *,
row_number() over(partition by company,industry,total_laid_off,percentage_laid_off,'date')   as row_num
from layoffs_staging;

-- Create a CTE to locate duplicate rows

with duplicate_cte as
(
select *,
row_number() over(partition by company,industry,total_laid_off,percentage_laid_off,'date')   as row_num
from layoffs_staging
)
select * 
from duplicate_cte
where row_num>1;

-- Check duplicate records for a specific company

select * from layoffs_staging
where company='oda';

with duplicate_cte as
(
select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions)   as row_num
from layoffs_staging
)
select * 
from duplicate_cte
where row_num>1;

select * from layoffs_staging
where company='casper';

with duplicate_cte as
(
select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions)   as row_num
from layoffs_staging
)
delete
from duplicate_cte
where row_num>1;

select * from layoffs_staging;

-- Create a second staging table including row numbers

CREATE TABLE `world_layoffs`.`layoffs_staging2` (
`company` text,
`location`text,
`industry`text,
`total_laid_off` INT,
`percentage_laid_off` text,
`date` text,
`stage`text,
`country` text,
`funds_raised_millions` int,
row_num INT
);

select * from layoffs_staging2;

-- Insert data and generate row numbers

insert into layoffs_staging2
select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,'date',stage,country,funds_raised_millions)   as row_num
from layoffs_staging;

-- Review duplicate rows

select * from layoffs_staging2
where row_num>1;

-- Remove duplicate records

delete
from layoffs_staging2
where row_num>1;

select * from layoffs_staging2;

-- ============================================================
-- STEP 2: STANDARDIZE DATA
-- ============================================================

-- Remove leading and trailing spaces from company names
-- standardize data :finding issues in data and fixing it

 select company,trim(company)
 from layoffs_staging2;
 
 update layoffs_staging2
 set company=trim(company);
 
 select * from layoffs_staging2;

-- Standardize Crypto industry labels
 
 select distinct industry 
 from layoffs_staging2
 order by 1;
 
 select * from layoffs_staging2
 where industry like 'crypto%';

update layoffs_staging2
set industry='Crypto'
where industry  like 'crypto%';

-- Standardize country names

select distinct country,trim(trailing '.'  from country)
from layoffs_staging2
order by 1;
 
update layoffs_staging2
set country =trim(trailing '.'  from country)
where country   like 'united%';

select * from layoffs_staging2
order by 1;

-- Convert date column from text to DATE format

select date,
str_to_date(`date`,'%m/%d/%Y')
from layoffs_staging2;

update layoffs_staging2
set `date`=str_to_date(`date`,'%m/%d/%Y')
;

alter table layoffs_staging2
modify column `date` date;

select * from layoffs_staging2;

-- ============================================================
-- STEP 3: HANDLE NULL AND BLANK VALUES
-- ============================================================

-- Identify rows where layoff information is missing

select * from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

-- Find missing industry values

select industry from layoffs_staging2
where industry is null
or industry='';

------------------------------
select * from layoffs_staging2
where company='Airbnb';

select * 
from layoffs_staging2 t1
join layoffs_staging2 t2
   on t1.company=t2.company
where ( t1.industry is null or t1.industry='')
and t2.industry is not null;

-- Convert blank industries to NULL

 update layoffs_staging2 
 set industry= null
 where industry ='';
 
 
 
select t1.industry,t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
   on t1.company=t2.company
where ( t1.industry is null or t1.industry='')
and t2.industry is not null;

-- Populate missing industries using records
-- from the same company

update layoffs_staging2 t1
join layoffs_staging2 t2
    on t1.company=t2.company
set t1.industry=t2.industry
where  t1.industry is null
and t2.industry is not null;

-- Verify results for Airbnb

select * from layoffs_staging2
where company='Airbnb';

-- ============================================================
-- STEP 4: REMOVE UNNECESSARY DATA
-- ============================================================

-- Delete rows where both layoff metrics are missing

select * from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

delete 
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

-- Remove helper column used for duplicate detection

alter table layoffs_staging2
drop column row_num;

-- Final cleaned dataset

select * from layoffs_staging2;
 
/* ============================================================
 
   Cleaning Tasks Performed:
   ✓ Removed duplicate records
   ✓ Standardized text values
   ✓ Converted dates to proper format
   ✓ Handled null and blank values
   ✓ Removed unnecessary rows and columns

============================================================ */