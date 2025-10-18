import random
import time

# 创建一个包含学生成绩的字典列表（模拟Lua表）
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 96},
    {"name": "钱七", "score": 88}
]

# 计算平均分
total = sum(student["score"] for student in student_grades)
average = total / len(student_grades)

# 打印结果
print("学生成绩:")
for student in student_grades:
    print(f"{student['name']}: {student['score']}")
print(f"平均分: {average:.2f}")

# 生成随机文件名
file_name = f"student_data_{int(time.time())}{random.randint(1000, 9999)}.lua"

# 将数据保存为Lua格式的文件
with open(file_name, "w", encoding="utf-8") as file:
    file.write("-- 学生成绩数据\n")
    file.write("local studentGrades = {\n")
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
    file.write("}\n")
    file.write(f"local average = {average}\n")
    file.write("return {grades = studentGrades, average = average}\n")

print(f"数据已保存到文件: {file_name}")