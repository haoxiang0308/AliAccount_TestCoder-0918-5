#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string result = "output_";
    
    // Use current time to seed the random number generator
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Generate a random string of 10 characters
    for (int i = 0; i < 10; ++i) {
        result += charset[dis(gen)];
    }
    
    result += ".txt";
    return result;
}

int main() {
    // Define an example array - in a real application you might read this from input
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 12, 4, 6};
    
    std::cout << "Array elements: ";
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    // Find the maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    std::cout << "Maximum element: " << maxElement << std::endl;
    
    // Generate a random file name
    std::string fileName = generateRandomFileName();
    std::cout << "Writing result to file: " << fileName << std::endl;
    
    // Write the maximum element to the file
    std::ofstream outFile(fileName);
    if (outFile.is_open()) {
        outFile << maxElement;
        outFile.close();
        std::cout << "Successfully wrote maximum value to the file." << std::endl;
    } else {
        std::cerr << "Error: Could not open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}