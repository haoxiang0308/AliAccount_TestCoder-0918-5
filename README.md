# 学生成绩管理系统

这个项目包含一个学生成绩管理系统，可以存储学生成绩、计算平均分，并将数据保存到随机命名的Lua文件中。

## 文件说明

- `student_grade_manager_py.py` - Python实现的学生成绩管理系统
- `student_grade_manager.lua` - Lua实现的学生成绩管理系统框架
- `demo.lua` - Lua演示脚本
- `student_data_*.lua` - 自动生成的包含学生成绩数据的Lua文件

## 功能特点

1. 存储学生成绩（姓名和分数）
2. 计算平均分
3. 添加新学生
4. 显示所有成绩
5. 将数据保存到随机命名的Lua文件中

## 使用方法

运行Python脚本：
```bash
python3 student_grade_manager_py.py
```

这将：
- 显示初始学生成绩
- 添加一个新学生
- 计算更新后的平均分
- 生成一个随机命名的Lua文件保存数据

## 生成的Lua文件格式

生成的Lua文件包含：
- 一个名为`studentGrades`的表，包含所有学生的姓名和分数
- 计算出的平均分
- 返回一个包含成绩和平均分的表，可被其他Lua脚本导入使用

例如：
```lua
-- 学生成绩数据
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 96},
    {name = "钱七", score = 88},
    {name = "孙八", score = 90},
}
local average = 88.17
return {grades = studentGrades, average = average}
```