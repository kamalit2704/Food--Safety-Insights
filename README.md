# Part 1 - Python Foundations

## Project
FoodSafety Insights: Restaurant Inspection Intelligence

## Objective
Load, inspect, clean, validate, and summarize synthetic restaurant
inspection data using Python foundations.

## Dataset
The project uses four CSV files:
- establishments.csv
- inspections.csv
- violations.csv
- violation_codes.csv

## Python Concepts
- Variables and data types
- Lists, tuples, sets, and dictionaries
- Loops and conditional statements
- Functions and exception handling
- Dictionary lookups and counters
- Data cleaning and validation
- Duplicate and orphan record checks
- Score and grade calculations
- Assertions and file exports

## Data Cleaning
- Standardized borough and cuisine values.
- Validated ZIP codes and inspection dates.
- Normalized violation codes to uppercase.
- Removed orphan inspections and violations.
- Checked exact duplicate inspection records.
- Checked repeated visits using establishment ID,
  inspection date, and inspection type.
- Excluded placeholder dates from repeated-visit detection.

## Scores and Grades
Violation points are calculated using the violation code lookup.

Recorded inspection scores are compared with calculated
violation point totals. Disagreements are reported rather
than silently overwriting recorded scores.

Calculated grade thresholds:
- A: 0 to 13
- B: 14 to 27
- C: 28 and above

Recorded grades and calculated grades are maintained separately.

Risk categories:
- Low Risk
- Medium Risk
- High Risk
- Unknown

## Final Score Reconciliation
- Total violation codes: 26
- Inspections with calculated points: 27,086
- Matching scores: 30,263
- Score disagreements: 487
- Missing recorded scores: 1,079
- Remaining unknown violation records: 250

The remaining unknown violation records use code 99Z.
Their violation points cannot be calculated because this
code is not included in the violation code lookup.

Score disagreements may have multiple causes and are not
automatically treated as data errors.

## Output Files
The outputs folder contains:
- establishments_cleaned.csv
- inspections_cleaned.csv
- violations_cleaned.csv
- violation_codes_cleaned.csv
- inspections_enriched.csv
- part1_summary.txt
- score_reconciliation.txt

## How to Run
1. Open part1.ipynb in Google Colab.
2. Upload or place the four original CSV files in the data folder.
3. Run the notebook cells in order.
4. Check the generated files in the outputs folder.

## Tools
- Python
- Pandas
- Google Colab

No machine learning or NLP libraries are used.

## Dataset Source
Synthetic FoodSafety dataset supplied for educational use.

## AI Assistance
AI assistance was used for learning, code explanation,
debugging, and project development.
