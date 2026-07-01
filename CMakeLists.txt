cmake_minimum_required(VERSION 3.16)
project(cpp_lint_template CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_compile_options(
  -std=c++20
  -Wall
  -Wextra
  -Wpedantic
  -Wunused-variable
  -Wunused-function
  -Wshadow
  -Werror
  -O3
)

# Point git at the tracked hooks in .githooks so contributors get the
# pre-commit checks automatically as soon as they configure the project.
find_package(Git QUIET)
if(GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
  execute_process(
    COMMAND ${GIT_EXECUTABLE} config core.hooksPath .githooks
    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
    RESULT_VARIABLE GIT_HOOKS_SETUP_RESULT
  )
  if(GIT_HOOKS_SETUP_RESULT EQUAL 0)
    message(STATUS "Git hooks configured: core.hooksPath set to .githooks")
  else()
    message(WARNING "Failed to configure git hooks (core.hooksPath). Pre-commit checks will not run automatically.")
  endif()
else()
  message(WARNING "Not a git repository or git not found; skipped configuring core.hooksPath. Pre-commit checks will not run automatically.")
endif()

add_executable(main src/main.cpp)
