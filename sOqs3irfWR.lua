function calculate_circle_area(radius)
    if radius < 0 then return nil, "Radius cannot be negative" end
    return math.pi * radius * radius
end
