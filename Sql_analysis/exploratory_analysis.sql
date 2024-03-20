
-- 1) YEARLY DISTRIBUTION OF INSPECTIONS CARRIED OUT, THE ESTABLISHMENTS AND VIOLATIONS

SELECT 
	EXTRACT (YEAR FROM inspection_date) AS inspection_year,
	COUNT(distinct(inspection.inspection_id)) total_inspections,
	COUNT(distinct(violation.inspection_id)) total_violated_establishments,
	COUNT(violation.inspection_Id) total_violations 
FROM 
	INSPECTION
LEFT JOIN
	violation
ON 
	violation.inspection_id = inspection.inspection_id
GROUP BY
	inspection_year
ORDER BY 
	inspection_year;
	

-- 2) TOP 10 INSPECTED ESTABLISHMENTS

SELECT
	establishment.license_no,
	establishment,
	count(inspection_id) number_of_times_inspected
FROM 
	establishment
JOIN
	inspection
ON 
	establishment.license_no = inspection.license_no 
GROUP BY
	1,2
ORDER BY 
	number_of_times_inspected DESC
LIMIT
	10;
	
-- 3) TOP 10 VIOLATION PRONE ESTABLISHMENTS

SELECT
	inspection.license_no,
	establishment,
	count(violation.inspection_id) total_violations
FROM 
	inspection
JOIN
	establishment
ON 
	inspection.license_no = establishment.license_no 
JOIN 
	violation
ON
	inspection.inspection_id = violation.inspection_id
GROUP BY
	1,2
ORDER BY 
	total_violations DESC
LIMIT
	10;
	
-- 4) FACILITY TYPES WITH PROMINENT VIOLATIONS

SELECT
	establishment.facility_type,
	count(violation.inspection_id) total_violations
FROM 
	establishment
JOIN
	inspection
ON 
	inspection.license_no = establishment.license_no 
JOIN 
	violation
ON
	inspection.inspection_id = violation.inspection_id
GROUP BY
	1
ORDER BY 
	total_violations DESC
LIMIT
	10;
	
	
-- 5) OVERALL RESULTS DISTRIBUTION

SELECT 
	results,
	ROUND((count (*)/ CAST((SELECT COUNT(*) FROM inspection) AS numeric) * 100), 2) as overall_percentage
FROM
	inspection
GROUP BY
	results
ORDER BY
	overall_percentage DESC;


-- 6) VIOLATION DISTRIBUTION PER WARD

WITH ward_cte AS (
SELECT 
	inspection.inspection_id,
	inspection_type,
	establishment.license_no,
	risk_level,
	ward
FROM 
	inspection
RIGHT JOIN 
	violation
ON
	inspection.inspection_id = violation.inspection_id
JOIN
	establishment
ON 
	inspection.license_no = establishment.license_no )

SELECT
	ward, 
	risk_level,
	COUNT(ward) total_count
FROM 
	ward_cte
GROUP BY
	1,2
ORDER BY
	ward,
	total_count DESC,
	risk_level;

