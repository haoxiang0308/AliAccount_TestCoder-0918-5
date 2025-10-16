#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_data_" << dis(gen) << extension;
    return oss.str();
}

// 将两个值保存到随机命名的文件中
template<typename T>
std::string saveToRandomFile(const T& a, const T& b, const std::string& extension = ".txt") {
    std::string filename = generateRandomFileName(extension);
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Value A: " << a << std::endl;
        file << "Value B: " << b << std::endl;
        file.close();
        std::cout << "Data saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
    
    return filename;
}

// 示例用法
int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    swap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 保存到随机文件
    std::string filename1 = saveToRandomFile(x, y, ".txt");
    
    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    swap(str1, str2);
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    // 保存到随机文件
    std::string filename2 = saveToRandomFile(str1, str2, ".txt");
    
    // 测试浮点数
    double d1 = 3.14, d2 = 2.71;
    std::cout << "\nBefore swap: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    
    swap(d1, d2);
    std::cout << "After swap: d1 = " << d1 << ", d2 = " << d2 << std::endl;
    
    // 保存到随机文件
    std::string filename3 = saveToRandomFile(d1, d2, ".dat");
    
    return 0;
}