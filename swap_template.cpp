#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为随机数种子
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    // 创建包含时间戳和随机数的文件名
    std::time_t now = std::time(0);
    std::string fileName = "swap_data_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    
    return fileName;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveToRandomFile(const T& a, const T& b, const std::string& description = "") {
    std::string fileName = generateRandomFileName(".txt");
    
    std::ofstream file(fileName);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "Value A: " << a << std::endl;
        file << "Value B: " << b << std::endl;
        file.close();
        
        std::cout << "Data saved to file: " << fileName << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    
    swapValues(x, y);
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl;
    
    // 保存交换后的值到随机命名的文件
    saveToRandomFile(x, y, "Integer swap example");
    
    // 示例：交换字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "\nBefore swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    swapValues(str1, str2);
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    // 保存交换后的值到随机命名的文件
    saveToRandomFile(str1, str2, "String swap example");
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap - a: " << a << ", b: " << b << std::endl;
    
    swapValues(a, b);
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl;
    
    // 保存交换后的值到随机命名的文件
    saveToRandomFile(a, b, "Double swap example");
    
    return 0;
}