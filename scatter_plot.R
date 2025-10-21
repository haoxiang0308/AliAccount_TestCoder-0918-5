# Скрипт R для построения диаграммы рассеяния
# Генерация случайных данных
set.seed(123)  # Для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)  # y линейно зависит от x с добавлением шума

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 19,  # Сплошные точки
     col = "blue"  # Цвет точек
)

# Добавление линии тренда
abline(lm(y ~ x), col = "red", lwd = 2)

# Сохранение графика в файл PNG
filename <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")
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