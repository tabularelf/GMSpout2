cmake_minimum_required(VERSION 3.23)

project(GMSpout2)

set(CMAKE_CXX_STANDARD 17)

message(STATUS "Spout path: ${CMAKE_CURRENT_SOURCE_DIR}/third_party/SpoutDX")

add_library(GMSpout2 SHARED
    src/exports.cpp)

target_include_directories(GMSpout2 PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/third_party/SpoutDX/include
)

target_link_libraries(GMSpout2 PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/third_party/SpoutDX/lib/SpoutDX.lib
)