-- 生成随机文件名的函数
local function generate_random_filename()
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "student_data_"
    math.randomseed(os.time()) -- 设置随机种子
    
    for i = 1, 8 do
        local random_index = math.random(1, #chars)
        filename = filename .. chars:sub(random_index, random_index)
    end
    
    filename = filename .. ".lua"
    return filename
end

-- 学生成绩表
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

-- 创建结果数据表
local result_data = {
    students = student_grades,
    total_score = total_score,
    student_count = student_count,
    average_score = average_score
}

-- 生成随机文件名
local random_filename = generate_random_filename()

-- 将数据写入随机命名的文件
local file = io.open(random_filename, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local data = {\n")
    file:write("    total_score = " .. result_data.total_score .. ",\n")
    file:write("    student_count = " .. result_data.student_count .. ",\n")
    file:write("    average_score = " .. string.format("%.2f", result_data.average_score) .. ",\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(result_data.students) do
        file:write("        {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("    }\n")
    file:write("}\n\n")
    file:write("return data\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. random_filename)
else
    print("无法创建文件: " .. random_filename)
end