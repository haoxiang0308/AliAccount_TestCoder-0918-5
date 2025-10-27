// test.cpp - Simple test file
#include <iostream>
#include "../include/hello.h"

int main() {
    std::string msg = get_message();
    if (msg == "Hello, World!") {
        std::cout << "Test passed!" << std::endl;
        return 0;
    } else {
        std::cout << "Test failed!" << std::endl;
        return 1;
    }
}