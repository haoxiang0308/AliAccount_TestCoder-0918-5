function solve_quadratic(a, b, c)
    # Проверяем, что a не равно нулю (иначе это не квадратное уравнение)
    if a == 0
        error("Коэффициент 'a' не может быть равен нулю для квадратного уравнения")
    end
    
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    # Возвращаем решения в зависимости от значения дискриминанта
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования:
# println(solve_quadratic(1, -5, 6))  # Решение уравнения x^2 - 5x + 6 = 0
# println(solve_quadratic(1, -2, 1))  # Решение уравнения x^2 - 2x + 1 = 0
# println(solve_quadratic(1, 0, 1))   # Решение уравнения x^2 + 1 = 0