# Скрипт R для построения диаграммы рассеяния
# Для запуска скрипта установите R: https://www.r-project.org/
# Затем выполните: Rscript scatter_plot_12345.R
# 
# Генерация случайных данных
set.seed(123)  # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 19,  # Тип точки
     col = "blue"  # Цвет точек
)

# Сохранение графика в файл PNG со случайным именем
filename <- paste0("scatter_plot_output_", sample(10000:99999, 1), ".png")
png(filename, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 19,
     col = "blue"
)
dev.off()

cat("График сохранен в файл:", filename, "\n")