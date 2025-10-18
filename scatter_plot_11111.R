# Скрипт R для построения диаграммы рассеяния
# Для запуска скрипта установите R: https://www.r-project.org/
# Затем выполните: Rscript scatter_plot_11111.R
# 
# Генерация случайных данных
set.seed(999)  # Для воспроизводимости
x <- rnorm(300, mean=5, sd=2)
y <- x + rnorm(300, mean=0, sd=1)  # Добавляем корреляцию

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 8,  # Тип точки (звезда)
     col = "orange",  # Цвет точек
     cex = 0.7  # Размер точек
)

# Сохранение графика в файл PNG со случайным именем
filename <- paste0("scatter_plot_output_", sample(10000:99999, 1), ".png")
png(filename, width = 1400, height = 1000)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 8,
     col = "orange",
     cex = 0.7
)
dev.off()

cat("График сохранен в файл:", filename, "\n")