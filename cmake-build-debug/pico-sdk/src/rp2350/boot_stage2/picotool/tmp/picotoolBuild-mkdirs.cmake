# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/_deps/picotool-src")
  file(MAKE_DIRECTORY "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/_deps/picotool-src")
endif()
file(MAKE_DIRECTORY
  "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/_deps/picotool-build"
  "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/_deps"
  "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/pico-sdk/src/rp2350/boot_stage2/picotool/tmp"
  "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/pico-sdk/src/rp2350/boot_stage2/picotool/src/picotoolBuild-stamp"
  "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/pico-sdk/src/rp2350/boot_stage2/picotool/src"
  "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/pico-sdk/src/rp2350/boot_stage2/picotool/src/picotoolBuild-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/pico-sdk/src/rp2350/boot_stage2/picotool/src/picotoolBuild-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/Users/ciernava/Developer/withviktor/pi-projects/cpp_led_blink_button/cmake-build-debug/pico-sdk/src/rp2350/boot_stage2/picotool/src/picotoolBuild-stamp${cfgdir}") # cfgdir has leading slash
endif()
