#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Инициализируем массив чисел
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4};

    // Находим максимальное число в массиве
    int max_num = *std::max_element(numbers.begin(), numbers.end());

    // Генерируем случайное имя файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    std::string filename = "result_" + std::to_string(dis(gen)) + ".txt";

    // Открываем файл для записи
    std::ofstream file(filename);

    // Записываем максимальное число в файл
    file << max_num << std::endl;

    // Закрываем файл
    file.close();

    // Выводим имя файла и максимальное число для подтверждения
    std::cout << "Максимальное число: " << max_num << std::endl;
    std::cout << "Результат сохранен в файл: " << filename << std::endl;

    return 0;
}