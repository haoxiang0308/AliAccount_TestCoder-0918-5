# Скрипт R для построения диаграммы рассеяния
# Для запуска скрипта установите R: https://www.r-project.org/
# Затем выполните: Rscript scatter_plot_54321.R
# 
# Генерация случайных данных
set.seed(456)  # Для воспроизводимости
x <- rnorm(150)
y <- rnorm(150)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 16,  # Тип точки
     col = "green"  # Цвет точек
)

# Сохранение графика в файл PNG со случайным именем
filename <- paste0("scatter_plot_output_", sample(10000:99999, 1), ".png")
png(filename, width = 1024, height = 768)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 16,
     col = "green"
)
dev.off()

cat("График сохранен в файл:", filename, "\n")