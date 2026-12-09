# QuickJS for the Android 5 TV build

Based on [xiaoyaocz/dart_quickjs](https://github.com/xiaoyaocz/dart_quickjs/tree/5d56e52de900180b4a198397b4af902272247e3b), commit `5d56e52de900180b4a198397b4af902272247e3b`.
The QuickJS-ng C sources retain their MIT license in `LICENSE` and source headers.
The Dart files retain their upstream copyright notices.

This compatibility package replaces Dart 3.10 native asset hooks with a regular Android FFI plugin and CMake build targeting API 21. It retains the runtime API, memory and stack limits, disabled direct dispatch, and 16-byte ARM32 values used by the existing platform signatures. It is selected only by the TV Android 5 dependency overrides; the normal apps keep their original dependency.

The CMake project can also build a host library for tests. Set `DART_QUICKJS_LIBRARY_PATH` to its absolute path before running tests on a host OS.

The adapted runtime also uses UTF-8 byte lengths for scripts/string arguments and Dart-owned structs for constructed values. Upstream returned views into released native allocations, which caused invalid function arguments under Linux allocators; the FFI tests cover this lifetime issue.
