#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <ctime>

int main() {
    // Initialize a sample array
    std::vector<int> arr = {3, 5, 7, 2, 8, 6, 4};

    // Find the maximum element
    int max_val = *std::max_element(arr.begin(), arr.end());

    std::cout << "Maximum value in the array: " << max_val << std::endl;

    return 0;
}