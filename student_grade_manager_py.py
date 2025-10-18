import random
import time

class StudentGradeManager:
    """学生成绩管理系统"""
    
    def __init__(self):
        # 存储学生成绩的列表（模拟Lua表）
        self.grades = [
            {"name": "张三", "score": 85},
            {"name": "李四", "score": 92},
            {"name": "王五", "score": 78},
            {"name": "赵六", "score": 96},
            {"name": "钱七", "score": 88}
        ]
    
    def calculate_average(self):
        """计算平均分"""
        total = sum(student["score"] for student in self.grades)
        return total / len(self.grades)
    
    def add_student(self, name, score):
        """添加新学生"""
        self.grades.append({"name": name, "score": score})
    
    def display_grades(self):
        """显示所有成绩"""
        print("学生成绩:")
        for i, student in enumerate(self.grades, 1):
            print(f"{i}. {student['name']}: {student['score']}")
        print(f"平均分: {self.calculate_average():.2f}")
    
    def save_to_random_file(self):
        """保存到随机命名的Lua文件"""
        timestamp = int(time.time())
        random_num = random.randint(1000, 9999)
        file_name = f"student_data_{timestamp}_{random_num}.lua"
        
        with open(file_name, "w", encoding="utf-8") as file:
            file.write("-- 学生成绩数据\n")
            file.write("local studentGrades = {\n")
            for student in self.grades:
                file.write(f'    {{name = "{student["name"]}", score = {student["score"]}}},\n')
            file.write("}\n")
            file.write(f"local average = {self.calculate_average():.2f}\n")
            file.write("return {grades = studentGrades, average = average}\n")
        
        print(f"数据已保存到文件: {file_name}")
        return file_name

# 演示程序
if __name__ == "__main__":
    # 创建学生成绩管理器实例
    manager = StudentGradeManager()
    
    # 显示初始成绩
    print("=== 初始学生成绩 ===")
    manager.display_grades()
    
    # 添加新学生
    print("\n=== 添加新学生后 ===")
    manager.add_student("孙八", 90)
    manager.display_grades()
    
    # 保存到随机命名的Lua文件
    print("\n=== 保存数据 ===")
    saved_file_name = manager.save_to_random_file()
    
    print("\n程序执行完成！")