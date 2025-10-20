import random
import string
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "孙七", "score": 95}
]

# 计算平均分
total_score = sum(student["score"] for student in student_grades)
student_count = len(student_grades)
average_score = total_score / student_count

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.lua"

# 写入Lua文件
with open(filename, 'w', encoding='utf-8') as file:
    file.write("-- 学生成绩数据文件\n")
    file.write("local student_data = {\n")
    file.write("    students = {\n")
    for student in student_grades:
        file.write(f'        {{name = "{student["name"]}", score = {student["score"]}}},\n')
    file.write("    },\n")
    file.write(f"    total_score = {total_score},\n")
    file.write(f"    student_count = {student_count},\n")
    file.write(f"    average_score = {average_score:.2f}\n")
    file.write("}\n\n")
    file.write("return student_data\n")

print(f"数据已保存到文件: {filename}")
print("\n学生成绩列表：")
for student in student_grades:
    print(f"姓名: {student['name']}, 成绩: {student['score']}")
print(f"\n总分: {total_score}")
print(f"学生人数: {student_count}")
print(f"平均分: {average_score:.2f}")