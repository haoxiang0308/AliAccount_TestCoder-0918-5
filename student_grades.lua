-- 创建一个包含学生成绩的Lua表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 96},
    {name = "钱七", score = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(studentGrades) do
    total = total + student.score
end
local average = total / #studentGrades

-- 打印结果
print("学生成绩:")
for i, student in ipairs(studentGrades) do
    print(student.name .. ": " .. student.score)
end
print("平均分: " .. string.format("%.2f", average))

-- 将数据保存到文件
local fileName = "student_data_" .. os.time() .. math.random(1000, 9999) .. ".lua"
local file = io.open(fileName, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    file:write("}\n")
    file:write("local average = " .. average .. "\n")
    file:write("return {grades = studentGrades, average = average}\n")
    file:close()
    print("数据已保存到文件: " .. fileName)
else
    print("无法创建文件: " .. fileName)
end