-- Week 1 weekend: 10 business questions on Medicare Part D Spending by Drug.
-- Run in DuckDB:  duckdb partd.duckdb   then   .read sql/week1_partd_questions.sql
-- First check the real column names with:  DESCRIBE partd;
-- (Rows where Mftr_Name = 'Overall' are the all-manufacturer totals for a drug.
--  Use them for drug-level questions so you don't double count.)

CREATE OR REPLACE TABLE partd AS
SELECT * FROM read_csv_auto('data/partd_spending_by_drug.csv');

-- Q1. Which 10 drugs had the highest total Part D spending in the latest year?

-- Q2. What share of total spending do those top 10 drugs represent?

-- Q3. Which 10 drugs have the highest average spending per beneficiary?

-- Q4. How many drugs have more than one manufacturer? What is the average spend per claim
--     for single-manufacturer vs multi-manufacturer drugs?

-- Q5. Brand vs generic: treat rows where the brand name equals the generic name as generic.
--     What share of claims vs share of spending does each group have?

-- Q6. Which 10 drugs had the largest increase in spending per dosage unit over the last year?

-- Q7. Which drugs grew total spending by more than 50% between the first and last year?

-- Q8. Find every GLP-1 drug (semaglutide, tirzepatide, liraglutide, dulaglutide, exenatide)
--     and show spending by year.

-- Q9. Which manufacturer has the highest total spending across all its drugs?

-- Q10. Your own question: something a PBM formulary team would ask.
