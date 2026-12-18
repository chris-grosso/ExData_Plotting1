## plot4.R - 2x2 panel of power measurements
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

# Day-name ticks (Thu, Fri, Sat) at midnight, as in the reference plots;
# set explicitly because newer R versions label POSIXct axes differently
dayAxis <- function() {
    ticks <- seq(as.POSIXct("2007-02-01"), by = "day", length.out = 3)
    axis(1, at = ticks, labels = format(ticks, "%a"))
}

## ---- Plot 4 ----
png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))

# Top-left: Global active power
plot(power$DateTime, power$Global_active_power, type = "l", xaxt = "n",
     xlab = "", ylab = "Global Active Power")
dayAxis()

# Top-right: Voltage
plot(power$DateTime, power$Voltage, type = "l", xaxt = "n",
     xlab = "datetime", ylab = "Voltage")
dayAxis()

# Bottom-left: Energy sub metering
plot(power$DateTime, power$Sub_metering_1, type = "l", xaxt = "n",
     xlab = "", ylab = "Energy sub metering")
dayAxis()
lines(power$DateTime, power$Sub_metering_2, col = "red")
lines(power$DateTime, power$Sub_metering_3, col = "blue")
legend("topright", lty = 1, bty = "n", col = c("black", "red", "blue"),
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))

# Bottom-right: Global reactive power
plot(power$DateTime, power$Global_reactive_power, type = "l", xaxt = "n",
     xlab = "datetime", ylab = "Global_reactive_power")
dayAxis()
dev.off()
