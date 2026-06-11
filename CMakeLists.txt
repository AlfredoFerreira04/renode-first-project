cmake_minimum_required(VERSION 3.20)

# 1. Force the toolchain variables BEFORE the project() call
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

set(CMAKE_C_COMPILER arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_ASM_COMPILER arm-none-eabi-gcc)

# Tell CMake not to look for standard host libraries/tests during configuration
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

# 2. Now declare the project
project(stm32_renode C CXX ASM)

set(CMAKE_CXX_STANDARD 17)

# 3. Define the executable target
add_executable(firmware.elf
    src/main.cpp
    startup.s
)

# 4. Target compilation options (Architecture and optimization specific)
target_compile_options(firmware.elf PRIVATE
    -mcpu=cortex-m4
    -mthumb
    -O0
    -ffreestanding
    -g3 # Added for debug symbols, crucial for Renode step-by-step troubleshooting
)

# 5. Target link options (Ensure the linker script path is safely quoted)
target_link_options(firmware.elf PRIVATE
    -T "${CMAKE_SOURCE_DIR}/linker.ld"
    -mcpu=cortex-m4
    -mthumb
    -nostdlib
    -Wl,--gc-sections # Highly recommended: removes unused code to save space
)
