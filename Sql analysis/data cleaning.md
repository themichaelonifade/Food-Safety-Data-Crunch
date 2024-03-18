1. CREATING DATABASE TABLES

```sql
DROP TABLE IF EXISTS establishment;

CREATE TABLE establishment
	(license_no INTEGER PRIMARY KEY UNIQUE,
	 establishment VARCHAR(100),
	 facility_type VARCHAR(50),
	 risk_level INTEGER,
	 city VARCHAR(50),
	 ward SMALLINT
	);
```

```sql
DROP TABLE IF EXISTS inspection;
	
CREATE TABLE inspection
	(inspection_id INTEGER PRIMARY KEY UNIQUE,
	 inspection_date DATE,
	 inspection_type VARCHAR(50),
	 results VARCHAR(40),
	 employee_id INTEGER,
	 license_no INTEGER,
	 followup_to INTEGER
	);
```

```sql
DROP TABLE IF EXISTS violation;

CREATE TABLE violation
	(inspection_id INTEGER,
	 point_id INTEGER,
	 fine INTEGER
	);
```	
	
2. DATA IMPORT

```sql
COPY establishment 
FROM 'C:\Users\USER\Documents\Data Analysis\PortfolioFinal\ProjectOne\DataFile\ExcelCleaned\establishment.csv' 
DELIMITER ',' CSV HEADER;
```

```sql
COPY inspection 
FROM 'C:\Users\USER\Documents\Data Analysis\PortfolioFinal\ProjectOne\DataFile\ExcelCleaned\inspection.csv' 
DELIMITER ',' CSV HEADER;
```

```sql
COPY violation 
FROM 'C:\Users\USER\Documents\Data Analysis\PortfolioFinal\ProjectOne\DataFile\ExcelCleaned\violation.csv' 
DELIMITER ',' CSV HEADER;
```

3. DATA EXPLORATION
	
3.1) FINDING OUT THE NUMBER OF DISTINCT INSPECTIONS

```sql
SELECT 
    COUNT (DISTINCT(license_no)) number_of_establishments
FROM
    inspection;
```

3.2) FINDING OUT THE INSPECTIONS CARRIED OUT FOR ESTABLISHMENTS NOT PRESENT IN THE DATABASE

```sql
SELECT 
    * 
FROM
    INSPECTION
WHERE 
    license_no NOT IN 
		  (SELECT
            license_no
		  FROM
              establishment);
```			
			
3.3) ERASING THE VIOLATIONS THAT RESULTED FROM INSPECTIONS IN WHICH THE LICENSE_NO DOESN'T EXIST IN THE DATABASE

```sql
DELETE FROM violation
WHERE inspection_id IN
	(
	SELECT
		inspection_id
	FROM
		violation
	WHERE
		inspection_id
	IN
		(
		SELECT 
			inspection_id 
		FROM
			inspection
		WHERE 
			license_no NOT IN 
			(
			SELECT 
		 		license_no
			FROM
				establishment)));
```
				
3.4) DELETING RECORDS FOR INSPECTIONS CARRIED OUT FOR ESTABLISHMENTS NOT PRESENT IN THE DATABASE

```sql
DELETE FROM inspection
WHERE inspection_id IN
	(SELECT 
		inspection_id 
	FROM
		INSPECTION
	WHERE 
		license_no NOT IN 
		(
		SELECT 
		 	license_no
		FROM
			establishment));
```
	
3.5) FINDING OUT IF ALL ESTABLISHMENTS WERE INSPECTED ATLEAST ONCE

```sql
(SELECT 
	DISTINCT (license_no)
FROM 
	inspection)

EXCEPT

(SELECT 
	license_no
FROM 
	establishment);
```


