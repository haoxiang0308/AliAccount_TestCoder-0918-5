import random
import string
import os

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_lowercase, k=10))
file_name = f"/workspace/{random_name}.lua"

# 学生成绩数据
student_grades = [
    {"name": "Alice", "score": 85},
    {"name": "Bob", "score": 92},
    {"name": "Charlie", "score": 78},
    {"name": "Diana", "score": 96},
    {"name": "Eve", "score": 88}
]

# 计算平均分
def calculate_average(grades):
    if len(grades) == 0:
        return 0
    total = sum(student["score"] for student in grades)
    return total / len(grades)

average = calculate_average(student_grades)

# 将数据写入随机命名的Lua文件
with open(file_name, "w") as file:
    file.write("-- 学生成绩数据 (随机生成的文件)\n")
    file.write("local studentData = {\n")
    
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
    
    file.write("}\n")
    file.write(f"\n-- 平均分\n")
    file.write(f"local average = {average:.2f}\n")
    file.write("\n-- 打印成绩信息\n")
    file.write('print("学生成绩列表:")\n')
    file.write("for i, student in ipairs(studentData) do\n")
    file.write('    print("学生: " .. student.name .. ", 成绩: " .. student.score)\n')
    file.write("end\n")
    file.write('print("\\n平均分: " .. average)\n')
    file.write("\nreturn {students = studentData, average = average}\n")

print(f"学生成绩数据已保存到文件: {file_name}")

# 显示生成的文件内容
print("\n生成的文件内容:")
with open(file_name, "r") as file:
    print(file.read())