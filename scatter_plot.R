# Создаем скрипт R для построения диаграммы рассеяния
# Генерируем случайные данные
set.seed(123)  # для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Создаем диаграмму рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 19,  # тип точки
     col = "blue"  # цвет точек
)

# Добавляем линию тренда
abline(lm(y ~ x), col = "red", lwd = 2)

# Сохраняем график в файл со случайным именем
library(uuid)
filename <- paste0("scatter_plot_", UUIDgenerate(), ".png")
png(filename, width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 19, 
     col = "blue"
)
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("График сохранен в файл:", filename, "\n")