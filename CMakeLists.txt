# CMakeLists.txt for enabling Vulkan backend for AMD iGPU support

cmake_minimum_required(VERSION 3.10)
project(VulkanAMDSupport)

# Find Vulkan
find_package(Vulkan REQUIRED)

if(Vulkan_FOUND)
    message(STATUS "Vulkan found!")
    include_directories(${Vulkan_INCLUDE_DIRS})
    add_definitions(-DVK_USE_PLATFORM_WIN32_KHR)
else()
    message(FATAL_ERROR "Vulkan not found!")
endif()

# Set the target executable
add_executable(MyApp main.cpp)

# Link Vulkan libraries
target_link_libraries(MyApp ${Vulkan_LIBRARIES})
