# R script to create a bar chart and save it

# Create sample data
categories <- c("Product A", "Product B", "Product C", "Product D", "Product E")
values <- c(34, 67, 23, 89, 56)

# Create the bar chart with enhanced styling
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales (in thousands)",
        col = rainbow(length(categories)),
        border = "black",
        cex.names = 0.8,
        las = 2)

# Save the plot as a PNG file
png_filename <- paste0("barchart_", sample(1000:9999, 1), ".png")
png(png_filename, width = 1000, height = 600, res = 100)
barplot(values, 
        names.arg = categories,
        main = "Sales by Product Category",
        xlab = "Product Categories",
        ylab = "Sales (in thousands)",
        col = rainbow(length(categories)),
        border = "black",
        cex.names = 0.8,
        las = 2)
dev.off()

# Print confirmation
cat("Bar chart has been created and saved as", png_filename, "\n")