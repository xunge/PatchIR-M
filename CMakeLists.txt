cmake_minimum_required(VERSION 3.20)
project(PatchIR_M VERSION 2.0.0 LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

find_package(LLVM REQUIRED CONFIG)

if(LLVM_PACKAGE_VERSION VERSION_LESS "18.0" OR
   NOT LLVM_PACKAGE_VERSION VERSION_LESS "19.0")
  message(FATAL_ERROR
    "PatchIR-M requires LLVM 18.x, found ${LLVM_PACKAGE_VERSION}")
endif()
message(STATUS "Using LLVM ${LLVM_PACKAGE_VERSION}")
message(STATUS "LLVM_DIR=${LLVM_DIR}")

list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
include(AddLLVM)
include(HandleLLVMOptions)
include_directories(SYSTEM ${LLVM_INCLUDE_DIRS})
add_definitions(${LLVM_DEFINITIONS})
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)

if(NOT TARGET LLVM)
  message(FATAL_ERROR "Shared LLVM target required for CLI/plugin compatibility")
endif()
set(PATCHIRM_LLVM_LIBS LLVM)

add_library(patchirm_core STATIC
  src/PatchIR.cpp
  src/Matching.cpp
  src/Serialization.cpp
  src/Representation.cpp
  src/SnapshotAnalysis.cpp)
target_link_libraries(patchirm_core PUBLIC ${PATCHIRM_LLVM_LIBS})
target_include_directories(patchirm_core PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/include)
target_compile_options(patchirm_core PRIVATE -Wall -Wextra -Wpedantic)

add_executable(patchir-m tools/patchir-m.cpp)
target_link_libraries(patchir-m PRIVATE patchirm_core ${PATCHIRM_LLVM_LIBS})

add_library(PatchIRPass MODULE plugin/PatchIRPassPlugin.cpp)
target_link_libraries(PatchIRPass PRIVATE patchirm_core ${PATCHIRM_LLVM_LIBS})
set_target_properties(PatchIRPass PROPERTIES PREFIX "lib" OUTPUT_NAME "PatchIRPass")

include(CTest)
if(BUILD_TESTING)
  find_package(Python3 COMPONENTS Interpreter REQUIRED)
  add_test(NAME patchirm_integration
    COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/tests/run_tests.py
            $<TARGET_FILE:patchir-m> ${CMAKE_CURRENT_SOURCE_DIR}/tests/fixtures)
  add_test(NAME patchirm_plugin_parity COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/tests/test_plugin.py $<TARGET_FILE:patchir-m> $<TARGET_FILE:PatchIRPass>)
  add_test(NAME patchirm_matching_truth COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/tests/evaluate_matching.py $<TARGET_FILE:patchir-m>)
  add_test(NAME patchirm_v2_correctness COMMAND ${Python3_EXECUTABLE} ${CMAKE_CURRENT_SOURCE_DIR}/tests/test_v2.py $<TARGET_FILE:patchir-m>)
endif()

install(TARGETS patchir-m PatchIRPass
  RUNTIME DESTINATION bin
  LIBRARY DESTINATION lib)
