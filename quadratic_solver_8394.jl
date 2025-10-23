"""
Функция для решения квадратного уравнения вида ax² + bx + c = 0
Возвращает корни уравнения в виде кортежа (x1, x2)
"""
function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Пример использования:
println("Примеры решения квадратных уравнений:")
println("x² - 5x + 6 = 0: ", solve_quadratic(1, -5, 6))
println("x² - 2x + 1 = 0: ", solve_quadratic(1, -2, 1))
println("x² + 1 = 0: ", solve_quadratic(1, 0, 1))