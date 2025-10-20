-- 生成随机命名的Lua文件来存储学生成绩和平均分
math.randomseed(os.time()) -- 设置随机种子

-- Lua表存储学生成绩
local student_grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "孙七", score = 95}
}

-- 计算平均分
local total_score = 0
local student_count = #student_grades

for i, student in ipairs(student_grades) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 生成随机文件名
local random_name = ""
local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
for i = 1, 10 do
    random_name = random_name .. chars:sub(math.random(1, #chars), math.random(1, #chars))
end
local filename = random_name .. ".lua"

-- 创建包含学生成绩和平均分的Lua表
local data_to_save = {
    students = student_grades,
    total_score = total_score,
    student_count = student_count,
    average_score = average_score
}

-- 将数据写入随机命名的Lua文件
local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    for i, student in ipairs(student_grades) do
        file:write(string.format("        {name = \"%s\", score = %d},\n", student.name, student.score))
    end
    file:write("    },\n")
    file:write(string.format("    total_score = %d,\n", total_score))
    file:write(string.format("    student_count = %d,\n", student_count))
    file:write(string.format("    average_score = %.2f\n", average_score))
    file:write("}\n\n")
    file:write("return student_data\n")
    file:close()
    
    print("数据已保存到文件: " .. filename)
    print("\n学生成绩列表：")
    for i, student in ipairs(student_grades) do
        print("姓名: " .. student.name .. ", 成绩: " .. student.score)
    end
    print("\n总分: " .. total_score)
    print("学生人数: " .. student_count)
    print("平均分: " .. string.format("%.2f", average_score))
else
    print("无法创建文件: " .. filename)
end