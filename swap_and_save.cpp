#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 999999);
    
    std::ostringstream oss;
    oss << "swap_output_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string save_swap_result(T& a, T& b) {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 将结果写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file for writing." << std::endl;
        return "";
    }
}

// 演示函数
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap (integers): x = " << x << ", y = " << y << std::endl;
    std::string file1 = save_swap_result(x, y);
    std::cout << "After swap (integers): x = " << x << ", y = " << y << std::endl;
    
    std::cout << std::endl;
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap (strings): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string file2 = save_swap_result(str1, str2);
    std::cout << "After swap (strings): str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    std::cout << std::endl;
    
    // 测试浮点数
    double d1 = 3.14, d2 = 6.28;
    std::cout << "Before swap (doubles): d1 = " << d1 << ", d2 = " << d2 << std::endl;
    std::string file3 = save_swap_result(d1, d2);
    std::cout << "After swap (doubles): d1 = " << d1 << ", d2 = " << d2 << std::endl;
    
    return 0;
}