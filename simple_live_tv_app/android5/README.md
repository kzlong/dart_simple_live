# Android 5 TV compatibility build

This is a separate compatibility profile for Android 5.0 / API 21. The normal app and TV release builds retain their existing Flutter and dependency versions.

## Build locally

Use Flutter **3.32.8** (Dart **3.8.1**) and Java 17. Run these PowerShell commands from `simple_live_tv_app`, with that Flutter SDK on `PATH`:

```powershell
Copy-Item android5/pubspec_overrides.yaml pubspec_overrides.yaml
Copy-Item android5/pubspec.lock pubspec.lock
$env:SIMPLE_LIVE_ANDROID_MIN_SDK = '21'
flutter pub get --enforce-lockfile
flutter test
flutter build apk --release --split-per-abi
```

Android Studio / Gradle may download NDK 27.0.12077973 and CMake 3.22.1 on the first build. The compatibility QuickJS plugin builds its libraries for API 21; its sources are included in the repository.

Generated APKs are in `build/app/outputs/flutter-apk/`. Choose the APK matching the device's ABI; older TV boxes commonly use `armeabi-v7a`. Builds without a configured release keystore use the existing debug-signing fallback and may not install over a differently signed release.

Before claiming device support, install on Android 5 hardware and verify cold startup, remote control, all five platforms' playback and danmaku, IPTV, switching channels, and hardware/software decoding. An API 21 manifest and a successful build do not prove decoder or firmware compatibility.

## Return to the normal build

Remove the generated `pubspec_overrides.yaml`, unset `SIMPLE_LIVE_ANDROID_MIN_SDK`, restore the normal `pubspec.lock` from Git, and run `flutter pub get` using the normal Flutter 3.41.9 SDK. Do not commit the compatibility-generated platform plugin registrants over the normal versions.

## CI

`.github/workflows/build_tv_android5.yml` builds the compatibility APKs, runs the TV and QuickJS tests, checks that every APK declares `minSdk=21`, and uploads a `SimpleLive-TV-Android5` artifact. It does not publish a release.

The profile pins older Android plugins and Lottie, uses the local `dart_quickjs_legacy` FFI plugin instead of Dart 3.10 native asset hooks, and retains the existing danmaku and Windows player patches. Two TV option dialogs use the older radio API so they compile with Flutter 3.32 as well as the normal SDK.

## Validation

On 2026-12-09, the Flutter 3.32.8 build passed 46 TV tests, 102 offline core tests, and 5 QuickJS FFI tests (including UTF-8, argument lifetimes, memory/stack limits, and disposal). All three release APKs (`armeabi-v7a`, `arm64-v8a`, `x86_64`) built successfully. `aapt` confirmed API 21 minimum / API 35 target, and `apksigner` verified Android 5-compatible v1 signatures. Every APK contains its matching Flutter, app, QuickJS, and mpv native libraries.

Android 5 hardware startup, decoding, and playback have not been verified yet. The live-network diagnostic suite is separate from the offline checks; Bilibili danmaku and Douyin room search failed during an exploratory run and require separate platform/network/login diagnosis.
