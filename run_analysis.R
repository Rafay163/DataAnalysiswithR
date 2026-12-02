library(dplyr)

# 0. Download and unzip the dataset if not already present
zip_file <- "UCI_HAR_Dataset.zip"
if (!file.exists(zip_file)) {
  file_url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
  download.file(file_url, destfile = zip_file)
}
if (!file.exists("UCI HAR Dataset")) {
  unzip(zip_file)
}

# Read metadata
features <- read.table("UCI HAR Dataset/features.txt", col.names = c("index", "feature_name"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

# Read training data
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features$feature_name, check.names = FALSE)
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")

# Read test data
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features$feature_name, check.names = FALSE)
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")

# 1. Merge the training and the test sets to create one data set
x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
subject_all <- rbind(subject_train, subject_test)
merged_data <- cbind(subject_all, y_all, x_all)

# 2. Extract only the measurements on the mean and standard deviation for each measurement
selected_features <- grep("-(mean|std)\\(\\)", features$feature_name, value = TRUE)
tidy_data <- merged_data %>%
  select(subject, code, all_of(selected_features))

# 3. Use descriptive activity names to name the activities in the data set
tidy_data$code <- activities[tidy_data$code, "activity"]

# 4. Appropriately label the data set with descriptive variable names
names(tidy_data)[2] <- "activity"
names(tidy_data) <- gsub("^t", "Time", names(tidy_data))
names(tidy_data) <- gsub("^f", "Frequency", names(tidy_data))
names(tidy_data) <- gsub("Acc", "Accelerometer", names(tidy_data))
names(tidy_data) <- gsub("Gyro", "Gyroscope", names(tidy_data))
names(tidy_data) <- gsub("Mag", "Magnitude", names(tidy_data))
names(tidy_data) <- gsub("BodyBody", "Body", names(tidy_data))
names(tidy_data) <- gsub("-mean\\(\\)", "Mean", names(tidy_data))
names(tidy_data) <- gsub("-std\\(\\)", "STD", names(tidy_data))
names(tidy_data) <- gsub("-", "", names(tidy_data))

# 5. Create a second, independent tidy data set with the average of each variable
#    for each activity and each subject
final_tidy_data <- tidy_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

# Export the final tidy dataset
write.table(final_tidy_data, "tidy_data.txt", row.names = FALSE)
