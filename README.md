# Part 2 – NumPy and Pandas

## Project Title
FoodSafety Insights: Restaurant Inspection Intelligence

## Overview
This part focuses on inspecting, cleaning, transforming, and analysing the synthetic restaurant inspection dataset using Python, Pandas, and NumPy.

## Dataset
The project uses four CSV files:
- establishments.csv
- inspections.csv
- violations.csv
- violation_codes.csv

## Technologies Used
- Python
- Pandas
- NumPy
- Google Colab

## Main Tasks Completed
1. Loaded and inspected the datasets.
2. Identified more than 15 data quality issues.
3. Standardised borough, cuisine, ZIP code, date, score, and critical flag fields.
4. Analysed missing and invalid values.
5. Removed exact duplicate inspection records.
6. Separated orphan records from analysis-ready records.
7. Merged datasets and validated the relationships.
8. Created an anti-join for unmatched violation codes.
9. Created violation category summaries and pivot tables.
10. Generated inspection history features.
11. Identified repeat high-risk establishments.
12. Used NumPy arrays and vectorized operations.
13. Compared score banding using np.select and np.digitize.
14. Applied safe division and min-max normalization.
15. Performed percentile filtering, reshaping, and broadcasting.

## Important Results
- Establishments: 7,600
- Analysis-ready inspections: 31,984
- Analysis-ready violations: 102,350
- Violation codes: 26
- Duplicate inspection IDs remaining: 0
- Missing validated scores: 753
- Unmatched violation code records: 253

## Output Files
The outputs folder contains:
- establishments_analysis.csv
- inspections_analysis.csv
- violations_analysis.csv
- violation_codes_analysis.csv
- unmatched_violation_codes.csv
- repeat_offender_summary.csv
- part2_summary.txt

## Data Notes
Missing and invalid values were not silently replaced with invented values. Unknown violation codes were preserved separately for transparency.

## Limitations
The dataset is synthetic. Repeat offender status is a project-defined analytical label and is not a legal classification. Further review of remaining project requirements may be needed.

## How to Run
Open the Part 2 notebook in Google Colab and run the cells from top to bottom.

## Learning Outcome
This part demonstrates practical data inspection, cleaning, merging, historical analysis, and numerical computation using Pandas and NumPy.
