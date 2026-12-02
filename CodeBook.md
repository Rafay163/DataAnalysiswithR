# Code Book

## Data Source
The data used in this project comes from the **Human Activity Recognition Using Smartphones Dataset** collected from the embedded accelerometer and gyroscope of a Samsung Galaxy S II smartphone worn by 30 volunteers (aged 19–48 years) performing six daily activities.

- **Original Description:** http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
- **Dataset URL:** https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

## Transformations Performed
The `run_analysis.R` script performs the following steps to produce `tidy_data.txt`:

1. **Downloads and loads data:** Reads `features.txt`, `activity_labels.txt`, and the training (`subject_train.txt`, `X_train.txt`, `y_train.txt`) and test (`subject_test.txt`, `X_test.txt`, `y_test.txt`) datasets.
2. **Merges datasets:** Combines the training (7,352 rows) and test (2,947 rows) sets via `rbind()` and `cbind()` into a single data frame of 10,299 observations and 563 variables.
3. **Extracts mean and standard deviation measurements:** Filters columns to retain `subject`, activity `code`, and the 66 features matching `-(mean|std)()`.
4. **Applies descriptive activity names:** Replaces numeric activity codes (`1`–`6`) with their corresponding labels from `activity_labels.txt`.
5. **Labels variables descriptively:** Expands abbreviations and removes special characters (`()` and `-`):
   - Leading `t` $\rightarrow$ `Time`
   - Leading `f` $\rightarrow$ `Frequency`
   - `Acc` $\rightarrow$ `Accelerometer`
   - `Gyro` $\rightarrow$ `Gyroscope`
   - `Mag` $\rightarrow$ `Magnitude`
   - `BodyBody` $\rightarrow$ `Body`
   - `-mean()` $\rightarrow$ `Mean`
   - `-std()` $\rightarrow$ `STD`
6. **Creates independent summary dataset:** Groups by `subject` (30 subjects) and `activity` (6 activities) and computes the mean of each measurement variable, yielding a final tidy table of **180 rows and 68 columns** saved as `tidy_data.txt`.

## Variables in `tidy_data.txt`

### Identifiers
- `subject` (integer, `1`–`30`): Unique identifier of the test volunteer.
- `activity` (character): Activity performed during measurement:
  - `WALKING`
  - `WALKING_UPSTAIRS`
  - `WALKING_DOWNSTAIRS`
  - `SITTING`
  - `STANDING`
  - `LAYING`

### Averaged Measurement Variables (66 Numeric Features)
All signal values are normalized and bounded within `[-1, 1]` (dimensionless units). Accelerometer signals originate from standard gravity units (`g`), and gyroscope signals originate from radians/second (`rad/sec`). Each variable represents the average (`mean`) for a given `subject` and `activity` pair:

- `TimeBodyAccelerometerMeanX`, `TimeBodyAccelerometerMeanY`, `TimeBodyAccelerometerMeanZ`
- `TimeBodyAccelerometerSTDX`, `TimeBodyAccelerometerSTDY`, `TimeBodyAccelerometerSTDZ`
- `TimeGravityAccelerometerMeanX`, `TimeGravityAccelerometerMeanY`, `TimeGravityAccelerometerMeanZ`
- `TimeGravityAccelerometerSTDX`, `TimeGravityAccelerometerSTDY`, `TimeGravityAccelerometerSTDZ`
- `TimeBodyAccelerometerJerkMeanX`, `TimeBodyAccelerometerJerkMeanY`, `TimeBodyAccelerometerJerkMeanZ`
- `TimeBodyAccelerometerJerkSTDX`, `TimeBodyAccelerometerJerkSTDY`, `TimeBodyAccelerometerJerkSTDZ`
- `TimeBodyGyroscopeMeanX`, `TimeBodyGyroscopeMeanY`, `TimeBodyGyroscopeMeanZ`
- `TimeBodyGyroscopeSTDX`, `TimeBodyGyroscopeSTDY`, `TimeBodyGyroscopeSTDZ`
- `TimeBodyGyroscopeJerkMeanX`, `TimeBodyGyroscopeJerkMeanY`, `TimeBodyGyroscopeJerkMeanZ`
- `TimeBodyGyroscopeJerkSTDX`, `TimeBodyGyroscopeJerkSTDY`, `TimeBodyGyroscopeJerkSTDZ`
- `TimeBodyAccelerometerMagnitudeMean`, `TimeBodyAccelerometerMagnitudeSTD`
- `TimeGravityAccelerometerMagnitudeMean`, `TimeGravityAccelerometerMagnitudeSTD`
- `TimeBodyAccelerometerJerkMagnitudeMean`, `TimeBodyAccelerometerJerkMagnitudeSTD`
- `TimeBodyGyroscopeMagnitudeMean`, `TimeBodyGyroscopeMagnitudeSTD`
- `TimeBodyGyroscopeJerkMagnitudeMean`, `TimeBodyGyroscopeJerkMagnitudeSTD`
- `FrequencyBodyAccelerometerMeanX`, `FrequencyBodyAccelerometerMeanY`, `FrequencyBodyAccelerometerMeanZ`
- `FrequencyBodyAccelerometerSTDX`, `FrequencyBodyAccelerometerSTDY`, `FrequencyBodyAccelerometerSTDZ`
- `FrequencyBodyAccelerometerJerkMeanX`, `FrequencyBodyAccelerometerJerkMeanY`, `FrequencyBodyAccelerometerJerkMeanZ`
- `FrequencyBodyAccelerometerJerkSTDX`, `FrequencyBodyAccelerometerJerkSTDY`, `FrequencyBodyAccelerometerJerkSTDZ`
- `FrequencyBodyGyroscopeMeanX`, `FrequencyBodyGyroscopeMeanY`, `FrequencyBodyGyroscopeMeanZ`
- `FrequencyBodyGyroscopeSTDX`, `FrequencyBodyGyroscopeSTDY`, `FrequencyBodyGyroscopeSTDZ`
- `FrequencyBodyAccelerometerMagnitudeMean`, `FrequencyBodyAccelerometerMagnitudeSTD`
- `FrequencyBodyAccelerometerJerkMagnitudeMean`, `FrequencyBodyAccelerometerJerkMagnitudeSTD`
- `FrequencyBodyGyroscopeMagnitudeMean`, `FrequencyBodyGyroscopeMagnitudeSTD`
- `FrequencyBodyGyroscopeJerkMagnitudeMean`, `FrequencyBodyGyroscopeJerkMagnitudeSTD`
