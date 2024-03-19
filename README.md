# Food saftey Data Crunch

## Table of Contents
- [Project Overview](#project-overview)
- [Context](#context)
- [Dataset Information](#dataset-information)
- [Tools Used](#tools-used)
- [Data Cleaning](#data-cleaning)
- [Exploratory Data Analysis](#exploratory-data-analysis)
- [Insights](#insights)
- [Recommendations](#recommendations)
- [Reference](#reference) 


### Project Overview
---
As a trained Food technologist starting out a career in Data analytics, I made an attempt to showcase food safety concerns as would be analyzed by regulatory bodies in a bid to address food safety concerns. Food safety, according to the USDA, is defined as conditions and practices that preserve the quality of food to prevent contamination and food-borne illnesses. 

### Context
---
As a trained Data analyst working in a food safety/quality regulatory organization, I’ve been tasked by the new head to create a summary of the activities of the department for a number of prior years. This summary is meant to help guide efforts in **reducing food safety issues** for the coming year. Insights and recommendations should be submitted in two (2) weeks. 

### Dataset Information
---
The dataset used for this project was obtained from kaggle, click [here](https://www.kaggle.com/datasets/thedevastator/food-inspection-violations-dataset). 
The dataset consists of 5 tables namely: Establishment, Inspection, Violation, Employee and Inspection point. For the scope of this project, employee and inspection point tables were not utilized. A brief description of the information contained in the tables are given as follows:
Establishment: This contains information about the various types and names of establishments present in the organization’s database
Inspection: This houses inspection information carried out as well as the outcome of such inspections   
Violation: This is a record of violations with the stipulated fine mandated on violators.

### Tools Used
---
- Excel – Data Cleaning
- Postgresql – Data Analysis
- Tableau – Data Visualization

### Data Cleaning
Preliminary cleaning was done in excel then finalized using sql. The cleaning in excel involved checking for duplicates, removing unwated rows etc. Full details is documented [here]()

For the additional cleaning process done in sql, find the details by [clicking](Sql_analysis/data_cleaning.md)
.
### Exploratory Data Analysis
---
EDA involved providing answers to questions such as 
1.	What was the outcome(results) of inspections carried out.
2.	What facilities had the highest recorded violations.
3.	What type of facilities are prone to violations.
4.	What is the violation distribution in respect to the cities.

The sql queries can be [viewed at](./Sql_analysis/exploratory_analysis.sql)


