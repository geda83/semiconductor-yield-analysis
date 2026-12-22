
# Semiconductor Defect Detection and Yield Analysis

**Author:** Geda Tafa

## Project Description

Analyzed real semiconductor manufacturing data using Python, MATLAB, Statistical Process Control (SPC), and machine learning to investigate manufacturing failures.

## Engineering Dashboard

![Dashboard](Semiconductor_Dashboard.png)

## Key Results

| Measurement | Result |
|---|---:|
| Production samples | 1,567 |
| Passed | 1,463 |
| Failed | 104 |
| Manufacturing yield | 93.36% |
| Original variables | 590 |
| Cleaned variables | 446 |

## Machine Learning Results

| Metric | Original | Optimized |
|---|---:|---:|
| Detected failures | 4 | 12 |
| Missed failures | 17 | 9 |
| False alarms | 32 | 74 |
| Accuracy | 84.39% | 73.57% |
| Recall | 19.05% | 57.14% |

Failure detection recall increased by 38.10 percentage points on the preliminary test dataset.

## Technical Skills

- Semiconductor Manufacturing
- Python and MATLAB
- Statistical Process Control
- Data Cleaning
- Feature Selection
- Logistic Regression
- Machine Learning
- Yield Analysis
- Defect Detection

## MATLAB Verification

Manufacturing yield and model performance calculations were verified independently using MATLAB.

## Limitations

The optimized model detects more failures but produces more false alarms. Further validation is required. No actual manufacturing yield improvement has been demonstrated.

## Dataset Attribution

McCann, M. and Johnston, A. (2008).
SECOM Dataset, UCI Machine Learning Repository.

https://archive.ics.uci.edu/dataset/179/secom

Dataset license: CC BY 4.0.

## Career Relevance

Semiconductor Process Engineering, Yield Development, Defect Metrology, and Manufacturing Engineering.
