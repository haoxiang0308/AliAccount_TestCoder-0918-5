# Создание случайных данных для диаграммы рассеяния
set.seed(42)  # Для воспроизводимости результатов
x <- rnorm(100)
y <- rnorm(100)

# Генерация случайного имени файла
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Создание png файла с диаграммой рассеяния
png(random_name, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X-axis", ylab = "Y-axis", pch = 19, col = "blue")
dev.off()

cat("Scatter plot saved as:", random_name, "\n")