# Julia function to solve quadratic equations
function solve_quadratic(a, b, c)
    """
    Solves quadratic equation ax² + bx + c = 0
    Returns a tuple of the two roots (or same value twice for repeated root)
    """
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two distinct real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One repeated real root
        root = -b / (2*a)
        return (root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return (root1, root2)
    end
end

# Example usage:
println("Example: solving x² - 5x + 6 = 0")
roots = solve_quadratic(1, -5, 6)
println("Roots: ", roots)

println("\nExample: solving x² + 2x + 1 = 0")
roots = solve_quadratic(1, 2, 1)
println("Roots: ", roots)

println("\nExample: solving x² + x + 1 = 0")
roots = solve_quadratic(1, 1, 1)
println("Roots: ", roots)