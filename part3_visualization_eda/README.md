# FoodSafety Insights: Restaurant Inspection Intelligence

## Part 3 - Visualization and Exploratory Data Analysis

### 1. Project Overview

This part explores the synthetic Riverton restaurant food safety
inspection dataset using Python data analysis and visualization.

The objective is to understand inspection scores, violation patterns,
seasonal differences, restaurant history, and risk-ranking methods.

Lower inspection scores indicate better food safety performance.

### 2. Dataset

The analysis uses the cleaned CSV files prepared in Part 2:

- establishments_analysis.csv
- inspections_analysis.csv
- violations_analysis.csv
- violation_codes_analysis.csv

The dataset contains:

- 7,600 establishments
- 31,984 inspection records
- 102,350 violation records
- 26 violation codes

Cuisine labels were standardized during Part 3 analysis.
The final categories contain 36 cuisine types plus Unknown.

### 3. Tools and Libraries

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Google Colab

No machine learning or NLP libraries were used.
The ranking methods use transparent, rule-based calculations.

### 4. Data Preparation and Exploratory Analysis

The analysis includes:

- Dataset dimensions and data types
- Missing-value analysis
- Inspection score statistics
- IQR-based outlier identification
- Grade standardization
- Borough and cuisine analysis
- Violation category and criticality analysis
- Establishment size analysis
- Previous-versus-current inspection comparison

Statistical outliers were flagged for analysis and were not
automatically deleted.

### 5. Visualizations

The Part 3 notebook includes visual analysis of:

1. Inspection score distribution and grade boundaries
2. Monthly inspection score trends
3. Borough and cuisine score heatmap
4. Critical and non-critical violation patterns
5. Establishment size comparison
6. Previous-versus-current inspection scores
7. Cuisine inspection volume and average scores
8. Correlation between inspection scores and violation counts
9. Seasonal inspection score comparison
10. 60-day follow-up results
11. Historical ranking comparisons
12. Backtesting precision and lift comparisons

The required chart specifications and interpretations should be
checked against the project rubric before final submission.

### 6. Important Findings

- The average validated inspection score was 12.60.
- IQR analysis identified 1,302 statistical outliers.
- Summer average score was 14.19, compared with 12.00
  during non-summer months.
- The previous-versus-current comparison showed an average
  score decrease of 2.31 points.
- Among inspections followed within 60 days, 84.66% showed
  a lower subsequent score.
- These comparisons show associations and do not establish
  causal relationships.

### 7. Risk Ranking and Backtesting

Four historical rule-based ranking methods were evaluated:

- Historical average score
- Historical maximum score
- Historical latest score
- Historical combined score

A random baseline was generated using a fixed random seed.

For time-based backtesting:

- Training period: 2022-01-01 to 2024-12-31
- Testing period: 2025-01-01 to 2025-12-31
- Establishments with both historical and future inspections: 4,898

The historical average ranking achieved:

- Precision: 42.13%
- Recall: 17.96%
- Lift: 1.80

The results suggest that historical average scores can help
prioritize future inspections in this synthetic dataset.
The limited recall means many future high-risk establishments
were not identified.

### 8. Fairness and Limitations

- Establishments have different numbers of inspection records.
- Rankings based on small samples may be less reliable.
- Cuisine and borough differences can affect comparisons.
- Adjusted and reliability-based rankings were also explored.
- Follow-up inspections may be influenced by earlier inspection
  outcomes, so improvement percentages do not prove causation.
- The dataset is synthetic and findings should not be treated
  as real-world regulatory conclusions.

### 9. Output Files

The outputs folder contains analysis reports, CSV summaries,
visualizations, ranking comparisons, and the final briefing.

Important files include:

- part3_final_briefing.txt
- final_borough_cuisine_heatmap.png
- seasonal_comparison.png
- followup_result_chart.png
- backtest_performance_summary.csv
- backtest_precision_comparison.png
- backtest_lift_comparison.png

### 10. How to Run

1. Open the Part 3 notebook in Google Colab.
2. Upload or extract the cleaned Part 2 CSV files into the
   Part 3 data folder.
3. Run the notebook cells in order, from beginning to end.
4. Check that the outputs folder is generated.

### 11. Dataset Credit and AI Disclosure

Dataset: Synthetic FoodSafety dataset supplied for the course project.
Retain the exact dataset attribution required by the course instructions.

AI assistant tools were used for learning support, code explanations,
debugging, and project guidance. The notebook and results should be
reviewed and understood by the student before submission.
