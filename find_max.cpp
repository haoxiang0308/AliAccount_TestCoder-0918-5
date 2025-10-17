#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string result = "result_";
    
    // Use current time as seed
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate 10 random characters for the filename
    for (int i = 0; i < 10; ++i) {
        result += charset[dis(gen)];
    }
    
    result += ".txt";
    return result;
}

int main() {
    // Initialize an array of integers
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 12, 4, 6};
    
    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    // Print the array and the maximum element to console
    std::cout << "Array: ";
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    std::cout << "Maximum element: " << max_element << std::endl;
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the result to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "Array: ";
        for (int num : arr) {
            outFile << num << " ";
        }
        outFile << std::endl;
        outFile << "Maximum element: " << max_element << std::endl;
        outFile.close();
        std::cout << "Result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
        return 1;
    }
    
    return 0;
}