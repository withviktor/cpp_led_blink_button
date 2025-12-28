cmake_minimum_required(VERSION 4.1)

set(CMAKE_CXX_STANDARD 20)
set(PICO_BOARD pico2_w)

include($ENV{PICO_SDK_PATH}/pico_sdk_init.cmake)
project(cpp_led_blink_button C CXX ASM)
pico_sdk_init()

add_executable(cpp_led_blink_button main.cpp)

target_link_libraries(cpp_led_blink_button
        pico_stdlib              # for core functionality
        pico_cyw43_arch_none     # we need Wifi to access the GPIO, but we don't need anything else
)

pico_enable_stdio_usb(cpp_led_blink_button 1)
pico_enable_stdio_uart(cpp_led_blink_button 1)

pico_add_extra_outputs(cpp_led_blink_button)