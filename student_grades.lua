-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate average
local averageGrade = calculateAverage(studentGrades)

-- Print results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", averageGrade))

-- Create a new file with random name to save the data
local randomName = "student_data_" .. math.random(100000, 999999) .. ".lua"
local file = io.open(randomName, "w")

if file then
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n")
    file:write("\n-- Average grade\n")
    file:write("local averageGrade = " .. string.format("%.2f", averageGrade) .. "\n")
    file:write("\nreturn {grades = studentGrades, average = averageGrade}\n")
    
    file:close()
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end