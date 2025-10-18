# Скрипт R для построения диаграммы рассеяния
# Для запуска скрипта установите R: https://www.r-project.org/
# Затем выполните: Rscript scatter_plot_66666.R
# 
# Генерация случайных данных
set.seed(999)  # Для воспроизводимости
x <- rweibull(210, shape=1.5, scale=2)  # Распределение Вейбулла
y <- rgamma(210, shape=2, rate=1)  # Гамма-распределение

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 6,  # Тип точки (треугольник вверх)
     col = "gray",  # Цвет точек
     cex = 1.3  # Размер точек
)

# Сохранение графика в файл PNG со случайным именем
filename <- paste0("scatter_plot_output_", sample(10000:99999, 1), ".png")
png(filename, width = 2400, height = 2000)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 6,
     col = "gray",
     cex = 1.3
)
dev.off()

cat("График сохранен в файл:", filename, "\n")