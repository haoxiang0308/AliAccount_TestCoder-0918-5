# Función para resolver una ecuación lineal de la forma ax + b = 0
function resolver_ecuacion_lineal(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones (ecuación identidad)"
        else
            return "No hay solución (ecuación inconsistente)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Resolviendo la ecuación lineal: 2x + 4 = 0")
solucion = resolver_ecuacion_lineal(2, 4)
println("La solución es: $solucion")
