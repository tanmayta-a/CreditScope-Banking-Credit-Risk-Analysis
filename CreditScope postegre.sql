CREATE TABLE credit_risk (
    person_age INTEGER,
    person_income BIGINT,
    person_home_ownership VARCHAR(20),
    person_emp_length_filled NUMERIC(6,2),
    person_emp_length NUMERIC(6,2),
    loan_intent VARCHAR(30),
    loan_grade CHAR(1),
    loan_amnt NUMERIC(12,2),
    loan_int_rate NUMERIC(6,2),
    loan_status INTEGER,
    loan_percent_income NUMERIC(8,4),
    cb_person_default_on_file CHAR(1),
    cb_person_cred_hist_length INTEGER,
    loan_int_rate_filled NUMERIC(6,2),
    loan_percent_income_corrected NUMERIC(8,4)
);
SELECT COUNT(*) FROM CREDIT_RISK;
TRUNCATE TABLE credit_risk;

--Default vs non-default
select loan_status,count(*) as total_loans from credit_risk group by loan_status order by 1;


--missing values check

select 
count(*) filter(where loan_int_rate is null) as missing_interest_rate,
count(*) filter(where person_emp_length is null) as missing_emp_length
from credit_risk;


--overall default rate
SELECT
    COUNT(*) AS total_loans,
    SUM(loan_status) AS total_defaults,
    ROUND(AVG(loan_status::numeric) * 100, 2) AS default_rate
FROM credit_risk;


--Query-1:What is the overall size and default risk of the bank's loan portfolio?

SELECT
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_AMNT) AS TOTAL_LOAN_AMOUNT,
	SUM(
		CASE
			WHEN LOAN_STATUS = 1 THEN 1
			ELSE 0
		END
	) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK;

--Query 2: Which loan grades have the highest default risk?
SELECT
	LOAN_GRADE,
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	LOAN_GRADE
ORDER BY
	DEFAULT_RATE DESC;

--Query-3:Which loan purposes are associated with higher default rates?

SELECT
	LOAN_INTENT,
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	1
ORDER BY
	DEFAULT_RATE DESC;


--Query 4: Does a borrower's home ownership category show any variation in loan default risk?
SELECT
    person_home_ownership,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS total_defaults,
    ROUND(AVG(loan_status::NUMERIC) * 100, 2) AS default_rate
FROM credit_risk
GROUP BY person_home_ownership
ORDER BY default_rate DESC;


--Query 5:How does the interest rate relate to loan default risk?
SELECT
	CASE
		WHEN LOAN_INT_RATE_FILLED < 10 THEN 'Low Interest'
		WHEN LOAN_INT_RATE_FILLED < 15 THEN 'Medium Interest'
		ELSE 'High Interest'
	END AS INTEREST_CATEGORY,
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	INTEREST_CATEGORY
ORDER BY
	DEFAULT_RATE DESC;

--Query 6:How does a borrower's annual income level relate to laon default risk?

SELECT
	CASE
		WHEN PERSON_INCOME < 30000 THEN 'Low Income'
		WHEN PERSON_INCOME < 60000 THEN 'Medium Income'
		ELSE 'High Income'
	END AS INCOME_CATEGORY,
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	INCOME_CATEGORY
ORDER BY
	DEFAULT_RATE DESC;


--Query 7: Do borrowers taking loans that are large relative to their annual income have higher default risk?

select case when loan_percent_income_corrected <0.10 then 'Low Loan-to-Income'
            when loan_percent_income_corrected <0.20 then 'Medium Loan-to-Income'
            else 'High Loan-to-Income'
end as loan_income_category,
COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	LOAN_INCOME_CATEGORY
ORDER BY
	DEFAULT_RATE DESC;

--Query 8: Are borrowers with a previous credit default history more likely to default again?

SELECT
	CB_PERSON_DEFAULT_ON_FILE AS PREVIOUS_DEFAULT_HISTORY,
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	cb_person_default_on_file
ORDER BY
	DEFAULT_RATE DESC;


--Query 9: Does employment experience relate to borrower's loan default risk?
 select case when person_emp_length_filled <2 then 'Less than 2 years'
             when person_emp_length_filled <5 then '2-4 years'
			 when person_emp_length_filled <2 then '5-9 years'
			 else '10+ years'
			 end as employment_category,
			 COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	employment_category
ORDER BY
	DEFAULT_RATE DESC;

--Query 10: Which combination of loan grade and loan intent represents the highest credit risk for the bank?

SELECT
	LOAN_GRADE,
	LOAN_INTENT,
	COUNT(*) AS TOTAL_LOANS,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE,
	ROUND(
		SUM(
			CASE
				WHEN LOAN_STATUS = 1 THEN LOAN_AMNT
				ELSE 0
			END
		),
		2
	) AS DEFAULTED_LOAN_AMOUNT
FROM
	CREDIT_RISK
GROUP BY
	1,
	2
HAVING
	COUNT(*) >= 50
ORDER BY
	DEFAULT_RATE DESC;
	  
--Query 11: Which loan grades contribute the most to the bank's total lending amount and defaulted laon amount?

SELECT
	LOAN_GRADE,
	COUNT(*) AS TOTAL_LOANS,
	ROUND(SUM(LOAN_AMNT), 2) AS TOTAL_LOAN_AMOUNT,
	SUM(LOAN_STATUS) AS TOTAL_DEFAULTS,
	ROUND(
		SUM(
			CASE
				WHEN LOAN_STATUS = 1 THEN LOAN_AMNT
				ELSE 0
			END
		),
		2
	) AS DEFAULTED_LOAN_AMOUNT,
	ROUND(AVG(LOAN_STATUS::NUMERIC) * 100, 2) AS DEFAULT_RATE
FROM
	CREDIT_RISK
GROUP BY
	1
ORDER BY
	DEFAULTED_LOAN_AMOUNT;

--Query 12: Which loan grades contributes the largest share of all defaults in the bank's portfolio?

WITH
	GRADE_DEFAULTS AS (
		SELECT
			LOAN_GRADE,
			COUNT(*) AS TOTAL_LOANS,
			SUM(LOAN_STATUS) AS TOTAL_DEFAULTS
		FROM
			CREDIT_RISK
		GROUP BY
			LOAN_GRADE
	)
SELECT
	LOAN_GRADE,
	TOTAL_LOANS,
	TOTAL_DEFAULTS,
	ROUND(
		TOTAL_DEFAULTS * 100.0 / SUM(TOTAL_DEFAULTS) OVER (),
		2
	) AS DEFAULT_CONTRIBUTION_PCT,
	RANK() OVER (
		ORDER BY
			TOTAL_DEFAULTS DESC
	) AS DEFAULT_RANK
FROM
	GRADE_DEFAULTS
ORDER BY
	DEFAULT_CONTRIBUTION_PCT DESC;
	
--Query 13:Identify High-Value Loans within Each loan grade
WITH
	RANKED_LOANS AS (
		SELECT
			LOAN_GRADE,
			LOAN_AMNT,
			LOAN_STATUS,
			ROW_NUMBER() OVER (
				PARTITION BY
					LOAN_GRADE
				ORDER BY
					LOAN_AMNT DESC
			) AS LOAN_RANK
		FROM
			CREDIT_RISK
	)
SELECT
	LOAN_GRADE,
	LOAN_AMNT,
	LOAN_STATUS,
	LOAN_RANK
FROM
	RANKED_LOANS
WHERE
	LOAN_RANK <= 3
ORDER BY
	LOAN_GRADE,
	LOAN_RANK;






















	
