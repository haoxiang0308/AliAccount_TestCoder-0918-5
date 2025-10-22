import uuid
import json
from dataclasses import dataclass

# 定义一个表示坐标点的类（类似Scala的样例类）
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"

def save_point_to_random_file():
    # 创建一个点的实例
    point = Point(3.5, 4.2)
    
    # 生成随机文件名
    random_filename = f"point_{uuid.uuid4().hex}.txt"
    
    # 将点信息写入文件
    with open(random_filename, 'w') as file:
        file.write(str(point))
    
    print(f"坐标点已保存到文件: {random_filename}")
    print(f"点的坐标: {point}")
    
    return random_filename

if __name__ == "__main__":
    save_point_to_random_file()