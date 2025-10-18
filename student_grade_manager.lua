#!/usr/bin/env lua

-- 学生成绩管理系统
local StudentGradeManager = {}

-- 存储学生成绩的表
StudentGradeManager.grades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 96},
    {name = "钱七", score = 88}
}

-- 计算平均分
function StudentGradeManager.calculateAverage()
    local total = 0
    for i, student in ipairs(self.grades) do
        total = total + student.score
    end
    return total / #self.grades
end

-- 添加新学生
function StudentGradeManager.addStudent(name, score)
    table.insert(self.grades, {name = name, score = score})
end

-- 显示所有成绩
function StudentGradeManager.displayGrades()
    print("学生成绩:")
    for i, student in ipairs(self.grades) do
        print(string.format("%d. %s: %d", i, student.name, student.score))
    end
    print(string.format("平均分: %.2f", self:calculateAverage()))
end

-- 保存到随机命名的Lua文件
function StudentGradeManager.saveToRandomFile()
    local timestamp = os.time()
    local randomNum = math.random(1000, 9999)
    local fileName = string.format("student_data_%d_%d.lua", timestamp, randomNum)
    
    local file = io.open(fileName, "w")
    if file then
        file:write("-- 学生成绩数据\n")
        file:write("local studentGrades = {\n")
        for i, student in ipairs(self.grades) do
            file:write(string.format('    {name = "%s", score = %d},\n', student.name, student.score))
        end
        file:write("}\n")
        file:write(string.format("local average = %.2f\n", self:calculateAverage()))
        file:write("return {grades = studentGrades, average = average, calculateAverage = function() return average end}\n")
        file:close()
        print("数据已保存到文件: " .. fileName)
        return fileName
    else
        print("无法创建文件: " .. fileName)
        return nil
    end
end

-- 导出模块
return StudentGradeManager