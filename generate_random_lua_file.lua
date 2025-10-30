-- 生成随机命名的Lua文件并保存学生成绩数据
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local randomName = ""
for i = 1, 10 do
    randomName = randomName .. string.char(math.random(97, 122)) -- 生成随机小写字母
end

local fileName = "/workspace/" .. randomName .. ".lua"

-- 学生成绩数据
local studentGrades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分的函数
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

local average = calculateAverage(studentGrades)

-- 将数据写入随机命名的Lua文件
local file = io.open(fileName, "w")
if file then
    file:write("-- 学生成绩数据 (随机生成的文件)\n")
    file:write("local studentData = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("}\n")
    file:write("\n-- 平均分\n")
    file:write("local average = " .. string.format("%.2f", average) .. "\n")
    file:write("\n-- 打印成绩信息\n")
    file:write("print(\"学生成绩列表:\")\n")
    file:write("for i, student in ipairs(studentData) do\n")
    file:write("    print(\"学生: \" .. student.name .. \", 成绩: \" .. student.score)\n")
    file:write("end\n")
    file:write("print(\"\\n平均分: \" .. average)\n")
    file:write("\nreturn {students = studentData, average = average}\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. fileName)
else
    print("无法创建文件: " .. fileName)
end