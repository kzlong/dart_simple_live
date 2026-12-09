cmake_minimum_required(VERSION 3.15)
project(dart_quickjs LANGUAGES C)

add_library(dart_quickjs SHARED
  cutils.c dtoa.c libregexp.c libunicode.c quickjs.c)
target_include_directories(dart_quickjs PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")
set_target_properties(dart_quickjs PROPERTIES C_STANDARD 11 C_STANDARD_REQUIRED ON)
target_compile_definitions(dart_quickjs PRIVATE _GNU_SOURCE DIRECT_DISPATCH=0)

# Match the upstream bindings' 16-byte JSValue on 32-bit devices, too.
if(CMAKE_SIZEOF_VOID_P EQUAL 4)
  target_compile_definitions(dart_quickjs PRIVATE JS_NAN_BOXING=0)
endif()

if(MSVC)
  target_compile_definitions(dart_quickjs PRIVATE
    WIN32_LEAN_AND_MEAN _WIN32_WINNT=0x0601 "JS_EXTERN=__declspec(dllexport)")
  target_compile_options(dart_quickjs PRIVATE /experimental:c11atomics)
else()
  target_compile_options(dart_quickjs PRIVATE
    -fno-fast-math -fno-strict-aliasing -fno-omit-frame-pointer -fwrapv)
  target_link_libraries(dart_quickjs PRIVATE m)
  if(ANDROID)
    target_compile_options(dart_quickjs PRIVATE -fstack-protector-strong)
    if(ANDROID_ABI STREQUAL "armeabi-v7a")
      target_compile_options(dart_quickjs PRIVATE -marm)
    endif()
  elseif(UNIX AND NOT APPLE)
    target_link_options(dart_quickjs PRIVATE -Wl,-Bsymbolic)
  endif()
endif()
