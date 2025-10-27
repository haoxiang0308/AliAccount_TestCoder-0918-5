-- Lua script to create a table of student grades, calculate average, and save to a file

-- Create a table to store student grades
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Calculate the average grade
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.grade
end
local average = total / #student_grades

-- Print the grades and average
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end
print("Average Grade: " .. string.format("%.2f", average))

-- Function to generate a random filename
local function random_string(length)
    local result = ""
    math.randomseed(os.time())
    for i = 1, length do
        result = result .. string.char(math.random(97, 122)) -- ASCII 'a' to 'z'
    end
    return result .. ".lua"
end

-- Generate a random filename
local random_filename = random_string(10)

-- Save the student grades table and average to the random-named file
local file = io.open(random_filename, "w")
if file then
    file:write("-- Student grades data saved to random file\n")
    file:write("local student_grades = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n")
    file:write("local average = " .. string.format("%.2f", average) .. "\n")
    file:write("return {grades = student_grades, average = average}\n")
    file:close()
    print("Data saved to " .. random_filename)
else
    print("Error: Could not create file " .. random_filename)
end