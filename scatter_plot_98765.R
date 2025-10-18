# Скрипт R для построения диаграммы рассеяния
# Для запуска скрипта установите R: https://www.r-project.org/
# Затем выполните: Rscript scatter_plot_98765.R
# 
# Генерация случайных данных
set.seed(789)  # Для воспроизводимости
x <- runif(200, min=-10, max=10)
y <- runif(200, min=-10, max=10)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 17,  # Тип точки (треугольник)
     col = "purple",  # Цвет точек
     cex = 0.8  # Размер точек
)

# Сохранение графика в файл PNG со случайным именем
filename <- paste0("scatter_plot_output_", sample(10000:99999, 1), ".png")
png(filename, width = 1200, height = 900)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 17,
     col = "purple",
     cex = 0.8
)
dev.off()

cat("График сохранен в файл:", filename, "\n")