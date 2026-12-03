# vcpkg triplet for PocketFloppy: static arm64 libraries that share the
# app's libc++ (c++_shared) and target Android 10 (API 29).
set(VCPKG_TARGET_ARCHITECTURE arm64)
set(VCPKG_CRT_LINKAGE dynamic)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CMAKE_SYSTEM_NAME Android)
set(VCPKG_CMAKE_SYSTEM_VERSION 29)
set(VCPKG_MAKE_BUILD_TRIPLET "--host=aarch64-linux-android")
# CMake 4 scans C++ sources for modules and then trips over the host's std module (openal-soft).
set(VCPKG_CMAKE_CONFIGURE_OPTIONS -DANDROID_ABI=arm64-v8a -DANDROID_STL=c++_shared -DCMAKE_CXX_SCAN_FOR_MODULES=OFF)
set(VCPKG_BUILD_TYPE release)
