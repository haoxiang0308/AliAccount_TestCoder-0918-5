#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Define an array of numbers
    std::vector<int> numbers = {12, 45, 67, 23, 89, 34, 56, 78, 90, 11};
    
    // Find the maximum element
    int max_value = *std::max_element(numbers.begin(), numbers.end());
    
    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    int random_num = dis(gen);
    
    std::string filename = "max_result_" + std::to_string(random_num) + ".txt";
    
    // Write the maximum value to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum value in the array: " << max_value << std::endl;
        file.close();
        std::cout << "Maximum value " << max_value << " written to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file for writing!" << std::endl;
        return 1;
    }
    
    return 0;
}