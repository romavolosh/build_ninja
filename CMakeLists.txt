cmake_minimum_required(VERSION 3.10)

project(CalculatorProject LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)

add_library(calc STATIC
    add.cpp
    add.h
)

target_include_directories(calc PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(calculator
    main.cpp
)

target_link_libraries(calculator PRIVATE calc)

message(STATUS "CMake конфігурація завершена. Виконуваний файл: 'calculator'. Бібліотека: 'calc'.")
