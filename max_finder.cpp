#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

// Function to generate a random filename
std::string generateRandomFilename() {
    const std::string characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string filename = "output_";
    
    // Use current time as seed for random number generation
    std::srand(std::time(0));
    
    // Generate 10 random characters for the filename
    for (int i = 0; i < 10; ++i) {
        filename += characters[std::rand() % characters.length()];
    }
    
    filename += ".txt";
    return filename;
}

int main() {
    // Example array - you can modify this or make it user input
    std::vector<int> numbers = {15, 42, 8, 93, 27, 61, 3, 74, 19, 55};
    
    std::cout << "Array elements: ";
    for (int num : numbers) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    // Find the maximum element
    int max_value = *std::max_element(numbers.begin(), numbers.end());
    
    std::cout << "Maximum value in the array: " << max_value << std::endl;
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum value to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum value in the array: " << max_value << std::endl;
        file << "Array elements: ";
        for (size_t i = 0; i < numbers.size(); ++i) {
            file << numbers[i];
            if (i < numbers.size() - 1) {
                file << " ";
            }
        }
        file << std::endl;
        
        file.close();
        std::cout << "Maximum value saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}