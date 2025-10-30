-- 学生成绩数据 (随机生成的文件)
local studentData = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88},
}

-- 平均分
local average = 87.80

-- 打印成绩信息
print("学生成绩列表:")
for i, student in ipairs(studentData) do
    print("学生: " .. student.name .. ", 成绩: " .. student.score)
end
print("\n平均分: " .. average)

return {students = studentData, average = average}
