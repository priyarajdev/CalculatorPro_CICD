# CppCalculator

A simple C++ calculator application with unit testing using GoogleTest.

## Requirements

- Windows
- Visual Studio 2026
- **Desktop development with C++** workload
- CMake 3.15 or later
- GoogleTest

## Project Structure

```text
CalculatorPro/
├── CMakeLists.txt
├── README.md
├── build_and_run_release.bat
├── include/
│   └── calculator.h
├── src/
│   ├── calculator.cpp
│   └── main.cpp
└── tests/
    └── test_calculator.cpp
```

- `include/calculator.h`: Calculator class declaration
- `src/calculator.cpp`: Calculator implementation
- `src/main.cpp`: Application entry point
- `tests/test_calculator.cpp`: GoogleTest unit test
- `build_and_run_release.bat`: Builds and runs the Release executable

## Build and Run

Open a terminal in the repository directory and run:

```powershell
.\build_and_run_release.bat
```

The executable will be generated at:

```text
build\Release\app.exe
```

## Manual Release Build

```powershell
cmake -S . -B build -G "Visual Studio 18 2026"
cmake --build build --config Release
.\build\Release\app.exe
```

## Unit Test

`tests/test_calculator.cpp` verifies calculator addition:

```cpp
TEST(CalculatorTest, Add) {
    Calculator calc;
    EXPECT_EQ(calc.add(3, 4), 7);
}
```

The test target must be configured in `CMakeLists.txt` and GoogleTest must be installed or obtained through CMake FetchContent. After configuration, run:

```powershell
ctest --test-dir build -C Release --output-on-failure
```