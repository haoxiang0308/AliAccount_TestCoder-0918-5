import random
import string

def factorial(n):
    """
    计算给定数字的阶乘
    :param n: 非负整数
    :return: n的阶乘
    """
    if n < 0:
        raise ValueError("阶乘不能计算负数")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def save_factorial_function_to_random_file():
    """
    将阶乘函数保存到一个随机命名的文件中
    """
    # 生成随机文件名
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
    
    # 函数的源代码
    function_code = '''def factorial(n):
    """
    计算给定数字的阶乘
    :param n: 非负整数
    :return: n的阶乘
    """
    if n < 0:
        raise ValueError("阶乘不能计算负数")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
'''
    
    # 将函数代码写入随机命名的文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(function_code)
    
    print(f"阶乘函数已保存到文件: {random_filename}")
    return random_filename

# 示例使用
if __name__ == "__main__":
    # 测试阶乘函数
    print(f"5的阶乘是: {factorial(5)}")
    
    # 将函数保存到随机命名的文件
    random_file = save_factorial_function_to_random_file()