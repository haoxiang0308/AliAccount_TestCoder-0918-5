#!/usr/bin/env lua

-- 演示学生成绩管理系统的使用
local StudentGradeManager = require("student_grade_manager")

-- 显示初始成绩
print("=== 初始学生成绩 ===")
StudentGradeManager.displayGrades()

-- 添加新学生
print("\n=== 添加新学生后 ===")
StudentGradeManager.addStudent("孙八", 90)
StudentGradeManager.displayGrades()

-- 保存到随机命名的Lua文件
print("\n=== 保存数据 ===")
local savedFileName = StudentGradeManager.saveToRandomFile()

print("\n程序执行完成！")