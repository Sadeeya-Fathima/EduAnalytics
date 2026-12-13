# EduAnalytics — Datasets

This directory contains the original UCI Student Performance datasets and their processed, EduAnalytics-compatible CSV files. They are used for demonstration and validation of descriptive academic performance analytics, not for machine learning or prediction.

## 1. Source and attribution

The [Student Performance dataset](https://archive.ics.uci.edu/dataset/320/student+performance) from the UCI Machine Learning Repository describes secondary-school performance in two Portuguese schools, based on school reports and questionnaires. It provides separate Mathematics and Portuguese Language datasets.

**Dataset citation:** Cortez, P. (2008). *Student Performance* [Dataset]. UCI Machine Learning Repository. <https://doi.org/10.24432/C5TG7T>.

**Original research:** Cortez, P., & Silva, A. M. G. (2008). *Using data mining to predict secondary school student performance*. Proceedings of the 5th Annual Future Business Technology Conference.

**License:** [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). The original data is attributed to Paulo Cortez. The processed files are adaptations prepared for EduAnalytics by selecting fields, generating display labels and changing the CSV structure; the retained source values are unchanged. The datasets and adaptations are distributed under CC BY 4.0. This dataset license is distinct from any license governing the application code.

## 2. Directory structure

```text
data/
├── raw/
│   ├── student-mat.csv
│   ├── student-por.csv
│   └── student.txt
├── processed/
│   ├── uci_mathematics.csv
│   └── uci_portuguese.csv
└── README.md
```

| Original file | Processed file | Subject | Records |
| --- | --- | --- | ---: |
| `raw/student-mat.csv` | [`processed/uci_mathematics.csv`](processed/uci_mathematics.csv) | Mathematics | 395 |
| `raw/student-por.csv` | [`processed/uci_portuguese.csv`](processed/uci_portuguese.csv) | Portuguese Language | 649 |

`raw/student.txt` contains the original attribute descriptions. Keep the raw files unchanged. The combined count of 1,044 represents subject-specific records, not necessarily 1,044 distinct individuals. No cross-subject identity matching or merging is performed.

## 3. Preprocessing methodology

The datasets were prepared using Google Sheets and exported as comma-separated CSV files. The original semicolon-separated files were kept separately. To reproduce the preparation manually:

1. Open each original CSV in Google Sheets using the semicolon delimiter. Keep Mathematics and Portuguese Language separate.
2. Create a destination sheet with the exact six headers shown below (the headers correspond to the assessment labels configured in EduAnalytics).
3. Retain the original row order. Generate sequential display labels `MAT Student 001` through `MAT Student 395` and `POR Student 001` through `POR Student 649` for the respective files. These labels are generated pseudonyms, not real names or verified student identifiers.
4. Copy the original `G1`, `G2`, `G3`, `studytime` and `absences` values into the corresponding destination columns. Do not rescale grades, estimate study hours, convert absence counts into days, or replace zero grades with missing values.
5. Exclude all other original attributes from the processed files. No records were removed, merged, imputed or reordered during the verified conversion.
6. Check that all retained grades are within 0–20, study-time codes are integers 1–4, and absence counts are non-negative integers. Compare the five retained source fields row by row against the original sheet.
7. Export the destination sheet as a UTF-8, comma-separated CSV with its header row. Save it using the processed filename listed in Section 2.

### CSV schema

```csv
Student Name *,First Period Grade *,Second Period Grade *,Final Grade *,Study Time,Absences
```

| Source field | CSV column | Internal field | Meaning |
| --- | --- | --- | --- |
| Generated label | `Student Name *` | `student_name` | Pseudonymous display label |
| `G1` | `First Period Grade *` | `g1` | First-period grade (0–20) |
| `G2` | `Second Period Grade *` | `g2` | Second-period grade (0–20) |
| `G3` | `Final Grade *` | `g3` | Final grade (0–20) |
| `studytime` | `Study Time` | `studytime` | Original weekly study-time category code |
| `absences` | `Absences` | `absences` | Original count of school absences |

The asterisks are literal parts of the generated required-column headers for this assessment configuration. Do not remove them.

### Study-time categories

| Code | Weekly study-time range |
| ---: | --- |
| 1 | Under 2 hours |
| 2 | 2–5 hours |
| 3 | 5–10 hours |
| 4 | Over 10 hours |

The values are categories, not exact measured hours. They must not be averaged or used for Pearson correlation as if they were measured hours. Current EduAnalytics analytics detects UCI datasets using the source filename (containing `uci`, `student-mat` or `student-por`) and the presence of valid category codes. Preserve the processed filenames to enable this handling.

### Absence counts

The source describes `absences` as a count of school absences. It does not establish that every count represents a full day. The processed files preserve the original non-negative integer values, including zero. Interpret them as absence counts; do not assume days.

## 4. Import into EduAnalytics

For each file, open the dataset upload page and configure the following metadata:

| Form field | Mathematics | Portuguese Language |
| --- | --- | --- |
| Dataset name | UCI Student Performance - Mathematics | UCI Student Performance - Portuguese Language |
| Subject | Mathematics | Portuguese Language |
| Department | Not recorded | Not recorded |
| Academic year | Leave unspecified if unknown | Leave unspecified if unknown |
| Class, semester, or section | Not recorded | Not recorded |
| Maximum grade | 20 | 20 |
| G1 label | First Period Grade | First Period Grade |
| G2 label | Second Period Grade | Second Period Grade |
| G3 label | Final Grade | Final Grade |

1. Select **Generate CSV Structure**.
2. Upload the matching file from `processed/` without renaming it.
3. Review validation results and confirm the import.
4. Open **Analyze Dataset**, clear any active filters, and compare the dashboard with the reference statistics below.

The December 2026 demonstration imports used academic year `2026-27` as application demonstration metadata. It is not the historical source collection year. For new imports, leave the field unspecified unless the source academic year is established.

## 5. Verification and reference statistics

The original and processed Google Sheets were compared row by row for all five retained source attributes. All 395 Mathematics records and 649 Portuguese Language records were retained with no invalid or missing values in the six processed columns. Both datasets were successfully imported, and their unfiltered dashboard summary metrics were checked against independent calculations on 13 December 2026 (IST).

### Descriptive statistics

| Metric | Mathematics | Portuguese Language |
| --- | ---: | ---: |
| Records | 395 | 649 |
| Grade scale | 0–20 | 0–20 |
| Average G1 | 10.91 | 11.40 |
| Average G2 | 10.71 | 11.57 |
| Average G3 | 10.42 | 11.91 |
| Median G3 | 11.00 | 12.00 |
| Standard deviation of G3 (rounded) | 4.58 | 3.23 |
| First quartile (Q1) | 8.00 | 10.00 |
| Third quartile (Q3) | 14.00 | 14.00 |
| Minimum G3 | 0 | 0 |
| Maximum G3 | 20 | 19 |
| Average absence count | 5.71 | 3.66 |
| Minimum absence count | 0 | 0 |
| Maximum absence count | 75 | 32 |
| Invalid processed records | 0 | 0 |

### Final-grade distribution

| Performance category | Grade interval | Mathematics | Portuguese Language |
| --- | --- | ---: | ---: |
| Very low | 0 ≤ G3 < 5 | 39 | 16 |
| Low | 5 ≤ G3 < 9 | 63 | 49 |
| Moderate | 9 ≤ G3 < 13 | 162 | 308 |
| Good | 13 ≤ G3 < 17 | 107 | 230 |
| High | 17 ≤ G3 ≤ 20 | 24 | 46 |
| **Total** | | **395** | **649** |

### Study-time distribution

| Code | Mathematics records | Portuguese Language records |
| ---: | ---: | ---: |
| 1 | 105 | 212 |
| 2 | 198 | 305 |
| 3 | 65 | 97 |
| 4 | 27 | 35 |
| **Total** | **395** | **649** |

### Absence groups

| Absence count | Mathematics records | Portuguese Language records |
| --- | ---: | ---: |
| 0 | 115 | 244 |
| 1–5 | 134 | 234 |
| 6–10 | 80 | 122 |
| More than 10 | 66 | 49 |
| **Total** | **395** | **649** |

The above statistics describe the processed datasets; they do not establish causal relationships or imply prediction accuracy. Dashboard screenshots confirmed the summary metrics and visually consistent charts, including categorical study-time handling. Individual chart points, all filtered analyses and CSV export behavior were not exhaustively verified by the screenshot checks.

## 6. Known limitations and documentation alignment

- The frozen [MVP requirements](../docs/MVP_Scope_and_Requirements.md), Section 3.3, instruct that UCI study-time codes be left blank in the canonical field. The current implementation supports UCI categorical analysis, and the prepared files intentionally retain the original codes. This discrepancy requires controlled requirements reconciliation; this README does not amend the frozen specification.
- The attendance dashboard currently labels absence groups in days, even though the UCI source does not establish that unit. Numerical group membership is based on the original counts. Unit labels require correction before the results are represented as verified absence days.
- The current categorical recognition relies on filename and observed values rather than explicit per-dataset unit metadata.
- The source covers historical secondary-school data in Portugal, not current records from the institution demonstrating EduAnalytics. The source spans two schools, so each subject dataset must not be presented as a verified single classroom.
- The processed datasets retain only the fields needed by the current application. The full raw data is preserved for provenance; no additional personal identifiers are introduced. Do not attempt to re-identify participants or commit private institutional student records, credentials, databases or private academic evidence.

## 7. Related project documentation

- [Project README](../README.md)
- [MVP Scope and Requirements](../docs/MVP_Scope_and_Requirements.md)
- [Sprint 5 — CSV Upload and Data Validation](../docs/Sprint_5_CSV_Upload_Data_Validation.md)
- [Sprint 7 — Academic Analytics](../docs/Sprint_7_Academic_Analytics.md)
