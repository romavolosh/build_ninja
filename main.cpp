#include <iostream>
#include "add.h"

int main() {
    std::cout << "Демонстрація проекту C++" << std::endl;
    std::cout << "Виклик функції з бібліотеки..." << std::endl;
    std::cout << "2 + 3 = " << add(2, 3) << std::endl;
    return 0;
}
