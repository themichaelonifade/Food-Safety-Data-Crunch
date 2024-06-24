The dataset consisted of 5 csv files namely 
1) Inspection
2) Establishment
3) Violation
4) Employee
5) Inspection_point.

For the scope of the project, The employee dataset was excluded as the scope of this project does not cover analysis of the employees. The inspection_point dataset could not be used in the analysis as the information it contained lacked clarity.

## The Data cleaning process

Tool Used
- Excel

# Inspection
1) Check for duplicates
2) Remove unwanted column: index
3) Character cases were normalized. Upper and lower case were transformed to proper cases.
4) 'Two people ate and got sick' isn't a proper inspection_type and was hence changed to 'Suspected food poisoning'.
5) Kids cafe, Business not located, Taste of chicago and Tavern 1470 were not proper inspection_types and were changed to 'Undocumented'.
6) Inspection_type catergories were standardized and compressed. 96 inspection types(including blanks) was compressed to 50.
7) Blank inspection_types were changed to 'Undocumented'


# Establishment
1) Check for duplicates
2) Remove unwanted column: index, aka_name, address, state, zip, longitude and latitude.
3) Character cases were normalized. Upper and lower case were transformed to proper cases.
4) Dba_name was renamed to establishment
5) Blank facility_type rows were changed to 'Undocumented'; blank risk_level rows were aliased as '0'; blank city rows were aliased as 'Undocumented'.
6)  Facility_type catergories were standardized and compressed to 142 in total.

# Violation
1) Remove unwanted column: index, point_id (the inspection_point file couldn't be used), inspector comment.
2) Check for blanks.

The cleaned excel files were loaded unto Postgresql engine for further cleaning and analysis.
