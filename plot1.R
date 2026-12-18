## plot1.R - Histogram of Global Active Power
## ---- Load data: 2007-02-01 and 2007-02-02 only ----
zipUrl  <- "https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip"
zipFile <- "household_power_consumption.zip"
txtFile <- "household_power_consumption.txt"
if (!file.exists(txtFile)) {
    if (!file.exists(zipFile)) download.file(zipUrl, zipFile, mode = "wb")
    unzip(zipFile)
}

# Read only the lines for the two target days (fast; avoids loading 2M rows)
lines <- readLines(txtFile)
keep  <- c(1, grep("^(1|2)/2/2007;", lines))
power <- read.table(text = lines[keep], header = TRUE, sep = ";",
                    na.strings = "?", stringsAsFactors = FALSE)
rm(lines)

power$DateTime <- as.POSIXct(strptime(paste(power$Date, power$Time),
                                      format = "%d/%m/%Y %H:%M:%S"))
Sys.setlocale("LC_TIME", "C")   # English weekday labels (Thu/Fri/Sat)

## ---- Plot 1 ----
png("plot1.png", width = 480, height = 480)
hist(power$Global_active_power, col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()
