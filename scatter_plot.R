# Создаем случайные данные для диаграммы рассеяния
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)

# Генерируем случайное имя файла
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Сохраняем диаграмму рассеяния в файл
png(random_name, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")
abline(lm(y ~ x), col = "red")  # Добавляем линию регрессии
dev.off()

cat("Scatter plot saved as:", random_name, "\n")