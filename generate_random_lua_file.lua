-- 生成随机命名的Lua文件，存储学生成绩并计算平均分

-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分函数
function calculateAverage(grades)
    local total = 0
    local count = 0
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- 生成随机文件名
local randomName = "student_data_" .. math.random(10000, 99999) .. "_" .. os.time() .. ".lua"

-- 将数据写入随机命名的文件
local file = io.open(randomName, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local data = {\n")
    file:write("    grades = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("        {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("    },\n")
    
    local average = calculateAverage(studentGrades)
    file:write("    average = " .. string.format("%.2f", average) .. "\n")
    file:write("}\n\n")
    file:write("return data\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. randomName)
    print("\n学生成绩列表:")
    for i, student in ipairs(studentGrades) do
        print(i .. ". " .. student.name .. ": " .. student.score)
    end
    print("\n平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. randomName)
end