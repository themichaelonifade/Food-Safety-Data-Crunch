# Food safety Data Crunch

![food safety 2](https://github.com/themichaelonifade/Food-Safety-Data-Crunch/assets/163679606/5fd67535-92fa-4e44-a20e-1a0d6d8c91ca)



## Table of Contents
- [Project Overview](#project-overview)
- [Context](#context)
- [Dataset Information](#dataset-information)
- [Tools Used](#tools-used)
- [Data Cleaning](#data-cleaning)
- [Exploratory Data Analysis](#exploratory-data-analysis)
- [Insights](#insights)
- [Recommendations](#recommendations)
- [Visualization](#visualization)
- [Referrences](#referrences)



### Project Overview
---
As a trained Food technologist starting out a career in Data analytics, I made an attempt to showcase food safety concerns as would be analyzed by regulatory bodies in a bid to address food safety concerns. Food safety, according to the Food and Agriculture Organization of the United Nations (FAO), is defined as a science-based discipline, process or action that prevents food from containing substances that could harm a person’s health. Food safety aims to have food that is safe to eat through the use of conditions and practices that preserve the quality of food to prevent contamination and food-borne illnesses. 

### Context
---
As a trained Data analyst working in a food safety and quality regulatory organization, I’ve been tasked by the new head to create a summary of the activities of the department for a number of prior years. This summary is meant to help guide efforts in **reducing food safety cases and incidences** for the coming year. Insights and recommendations should be submitted in two (2) weeks. 


### Dataset Information
---
The dataset used for this project was obtained from [kaggle](https://www.kaggle.com/datasets/thedevastator/food-inspection-violations-dataset). 
The dataset consists of 5 tables namely: Establishment, Inspection, Violation, Employee and Inspection point. For the scope of this project, employee and inspection point tables were not utilized. A brief description of the information contained in the tables are given as follows:

Establishment: This contains information about the various types and names of establishments present in the organization’s database.

Inspection: This houses inspection information carried out as well as the outcome of such inspections.

Violation: This is a record of violations with the stipulated fine mandated on violators.


### Tools Used
---
- Excel – Data Cleaning
- Postgresql – Data Analysis
- Tableau – Data Visualization


### Data Cleaning
---
Preliminary cleaning was done in excel then finalized using sql. The cleaning in excel involved checking for duplicates, removing unwated rows etc. Full details is documented [here](data_cleaning.md)

For the additional cleaning process done in sql, find the details [here](Sql_analysis/data_cleaning.md)


### Exploratory Data Analysis
---
EDA involved providing answers to questions such as 
1.	What was the outcome(results) of inspections carried out.
2.	What facilities had the highest recorded violations.
3.	What type of facilities are prone to violations.
4.	What is the violation distribution in respect to the cities.

The sql queries can be viewed at this [section](./Sql_analysis/exploratory_analysis.sql)


### Insights
---
1. There was a postive correlation between the number of establishments inspected and number of violations for the years analysed. There was, however, a slight decline in these figures between 2011 and 2012 even though there was an increase in the total number of inspections carried out.
2. Resturants were discovered to have the highest overall instances of violations while facilties that provide groceries had the highest cases of violation for facilities appointed a risk level of 3, this accounts for more than 70% for this risk level.
3. Certain establishments have over the years consistently violated safety standards. Exploratory analysis reveal violations as high as 321 and 278 over a eight(8) year period(average of 30 violations per year). This suggests a blatant disregard for food safty policies.
4. A 70% decline in inspecion numbers was recorded for 2017 as against 2010 which had second lowest number of inspections for all the years. This decline could result in laxity on the part of the organization in ensuring adherence to food safety policies.
5. Inspection results showed 60% percent pass rate for overall inspections. This reduces to 45% for inspections carried out in establishments with a risk level of 3. There was in increase in the overall pass numbers from 2016 to 2017 but this could be as a result of the latter year having way less number of inspections.
6. Lots of inconsistencies were encountered in the file provided for analysis. Clear catergories for facility types would lead to more accurate results.
7. Chicago accounted for 99% of establishments in the database, inspected and with violations.



### Recommendations
---
1. Sensitization programmes that reiterate the importance of food safety need be heightened for resturants and grocery facilities as these are the major grounds for violations.
2. A Hazarad Analaysis and Critical Control Point (HACCP) review for the entire production/processing line for 'Illinois Sportservice Inc.' and 'Taqueria El Ranchito' should be carried out to highlight key areas that result in violations. Such review can be extended to 'Jimmy G's' and 'Food 4 less' as all are establishmets with high violations.
3. Inspection numbers for the coming year should be increased as inspections is the number one fire-sure way to ensure that establishments are adhereing to the safety principles/procedures.
4. A pass rate target should be created for the coming year as it becomes difficult to thorough assess expectations for inspections that result in a pass. The current figures for pass falls considerably short when compared with pass rates for other states such as Texas with similar analysis which aims at a 95% pass rate for inpectaions. View the cited report [here](http://fortworthtexas.clearpointstrategy.com/safety/percent-of-permitted-restaurants-with-a-passing-health-inspection-score/). Facilities should be subjected to closure or heavier fine if found short of the target pass mark.
5. More attention should be paid to the organization's records. This analysis excluded inspections for establishments which had no relative record in the establishments record. Facility and inspection types should be clearly defined and catergorized for more accurate results.

   

### Visualization
---

A snapshot of the dashboard is given below. Click [here](https://public.tableau.com/views/ExecutiveSummary_17084339923760/Dashboard2?:language=en-US&:sid=&:display_count=n&:origin=viz_share_link) for an interactive one.


![Dashboard 2 (4)](https://github.com/themichaelonifade/Food-Safety-Data-Crunch/assets/163679606/6110c304-f402-4509-aefd-f4deca643329)





### Referrences
---
1) https://www.fao.org/food-safety/background/qa-on-food-safety/en/
2) http://fortworthtexas.clearpointstrategy.com/safety/percent-of-permitted-restaurants-with-a-passing-health-inspection-score/
