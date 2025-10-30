#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Initialize a sample array
    std::vector<int> arr = {3, 5, 7, 2, 8, 6, 4};

    // Find the maximum element
    int max_val = *std::max_element(arr.begin(), arr.end());

    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    int random_num = dis(gen);
    std::string filename = "result_" + std::to_string(random_num) + ".txt";

    // Write the maximum value to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << max_val << std::endl;
        file.close();
        std::cout << "Maximum value " << max_val << " written to " << filename << std::endl;
    } else {
        std::cerr << "Could not open file for writing." << std::endl;
        return 1;
    }

    return 0;
}