cmake_minimum_required(VERSION 3.15)

project(CppCalculator)

set(CMAKE_CXX_STANDARD 17)

include_directories(include)

add_library(calculator
    src/calculator.cpp
)

add_executable(app
    src/main.cpp
)

target_link_libraries(app calculator)