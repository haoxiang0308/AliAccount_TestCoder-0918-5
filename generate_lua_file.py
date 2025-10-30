import random
import string
import os

def generate_random_filename(ext=".lua"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + ext

def create_lua_student_grades_file():
    """创建包含学生成绩表和平均分计算的Lua文件"""
    lua_content = '''-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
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

-- 计算平均分
local average = calculateAverage(studentGrades)

-- 打印结果
print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("姓名: " .. student.name .. ", 成绩: " .. student.score)
end

print("\\n平均分: " .. string.format("%.2f", average))

-- 返回数据以便其他脚本使用
return {
    students = studentGrades,
    average = average
}
'''
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    
    # 写入文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(lua_content)
    
    print(f"已创建文件: {random_filename}")
    print("文件内容:")
    print(lua_content)
    
    return random_filename

if __name__ == "__main__":
    filename = create_lua_student_grades_file()
    print(f"\n成功创建随机命名的Lua文件: {filename}")