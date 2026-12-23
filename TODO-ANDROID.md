# Android release readiness

**Completion: 73% (8 of 11 checklist items verified complete).** Count only checked top-level items; incomplete and unverified items count as zero. The closed testing release remains a draft.

## Checklist

- [x] API 36 compile and target configuration — **complete for benchmark build**
- [x] Android Gradle Plugin version configured — **complete**
- [x] NDK and native linker configuration — **complete for benchmark build**
- [x] `libmain.so` 16 KB ELF alignment — **complete for rebuilt benchmark**
- [x] `libSDL2.so` 16 KB ELF alignment — **complete for rebuilt benchmark**
- [x] Benchmark APK 16 KB ZIP alignment — **complete for the inspected APK**
- [x] ARM64 native output present — **complete for the inspected build**
- [x] Signed release AAB and Play App Signing — **complete for uploaded draft**
- [ ] Lifecycle and 16 KB device testing — **unverified**
- [ ] Privacy and Play declarations — **unverified**
- [ ] Play testing and production readiness — **unverified**

## Detailed items and verification criteria

### 1. API 36 compile and target configuration — complete for benchmark build

- **Complete in source:** `android-project/app/build.gradle` sets both `compileSdkVersion` and `targetSdkVersion` to **36**. The minimum is now **API 24** so the bundle is compatible with Play automatic protection.
- **Complete:** `:app:assembleBenchmark --offline` succeeded after the API 36 change.
- **Complete for benchmark on emulator:** The game and SDL activity launched and rendered on the API 36 16 KB ARM64 emulator (see item 9).
- **Complete for local release bundle (6 December 2026):** Release lint passed and the merged manifest records `targetSdkVersion=36`.
- **Unverified:** Ads dependency and permission behaviour on API 36, and runtime compatibility of the signed release build.
- **Verify:** Set both SDK values to 36, build and run the release variant, then inspect the merged manifest or final bundle for `targetSdkVersion=36`. Exercise affected platform behaviour on an API 36 device or emulator.

### 2. Android Gradle Plugin — complete for version configuration

- **Complete:** `android-project/build.gradle` declares AGP **8.12.3**; the wrapper uses Gradle **8.13**.
- **Complete for local release bundle (6 December 2026):** `:app:bundleRelease` succeeded with release lint.
- **Unverified:** Play-generated APKs have not been inspected.
- **Verify:** Build the updated release AAB after the SDK and native changes, then inspect generated APKs and Play Console warnings.

### 3. NDK and native linker — complete for benchmark build

- **Complete in source:** `android-project/app/CMakeLists.txt` now applies 16 KB page linker options to both `main` and `SDL2`.
- **Complete for benchmark:** The rebuilt native libraries have `0x4000` alignment.
- **Complete:** `android-project/app/build.gradle` pins NDK **27.0.12077973**, matching the local CMake caches. `:app:assembleBenchmark --offline` succeeds with that pin.
- **Verify:** Pin and use an NDK/toolchain that produces 16 KB compatible libraries, or apply appropriate linker options to **both** `main` and the actual SDL2 shared-library target. Clean native outputs, rebuild, and check every shipped ARM64 `.so` with `llvm-readelf -lW`.

### 4. `libmain.so` ELF alignment — complete for rebuilt benchmark

- **Complete for benchmark:** The earlier screenshot showed failure, but the rebuilt benchmark merged library now has **`0x4000`** alignment on every `LOAD` segment.
- **Complete for signed local release AAB (6 December 2026):** Every `LOAD` segment in all four packaged `libmain.so` ABIs has `0x4000` alignment. Play-generated APKs still need checking.
- **Verify:** Rebuild and inspect the **final packaged** ARM64 library; every `LOAD` segment must have alignment of at least **`0x4000`** (16 KB). Repeat for all release native libraries.

### 5. `libSDL2.so` ELF alignment — complete for rebuilt benchmark

- **Complete for benchmark:** The earlier screenshot showed failure, but the rebuilt benchmark merged library now has **`0x4000`** alignment on every `LOAD` segment. SDL2 required its own linker settings.
- **Complete for signed local release AAB (6 December 2026):** Every `LOAD` segment in all four packaged `libSDL2.so` ABIs has `0x4000` alignment.
- **Verify:** Rebuild SDL2 with compatible linker settings and check its final packaged `LOAD` segments for at least **`0x4000`** alignment.

### 6. APK ZIP alignment — complete for the inspected benchmark APK

- **Complete:** Android Build Tools 36 `zipalign -c -P 16 -v 4 android-project/app/build/outputs/apk/benchmark/app-benchmark.apk` returned **“Verification successful”**. This checks ZIP placement, not ELF `LOAD` alignment.
- **Unverified:** ZIP alignment of APKs generated from a release AAB.
- **Verify:** Run the same check against release and Play-generated APKs after rebuilding. Inspect whether packaged native libraries are compressed and apply the appropriate packaging check.

### 7. ARM64 output — complete for the inspected build

- **Complete:** The benchmark variant specifies `abiFilters 'arm64-v8a'`, and local benchmark output contains both ARM64 native libraries.
- **Complete for local release AAB (6 December 2026):** The bundle contains `libmain.so` and `libSDL2.so` for ARM64, ARMv7, x86 and x86_64.
- **Unverified:** Installability of Play-generated APKs on an ARM64 device.
- **Verify:** Inspect the release AAB/generated APKs for `lib/arm64-v8a/` and install and launch on a physical ARM64 device.

### 8. Signed AAB and Play App Signing — complete for uploaded draft

- **Complete locally (7 December 2026):** `:app:bundleRelease` passed normal release lint and produced a signed `android-project/app/build/outputs/bundle/release/app-release.aab`. `jarsigner -verify` returned `jar verified.` The uploaded bundle has version code **2**, version name **1.0**, minimum API **24**, target API **36**, and package `dev.luke10x.angelballs`.
- **Complete locally:** `Makefile.android` has `build-aab` and `verify-aab` targets. The upload key and passwords are excluded from Git; back up both `.private/angel-ball-upload.jks` and `.private/android-upload.properties` securely before depending on them.
- **Complete in Play Console (7 December 2026):** The closed testing draft lists bundle `2 (1.0)` with API `24+`; Play reports releases are signed by Google Play. The earlier API 21 bundle was removed from the draft. Release preview estimates a **187 MB** new install.
- **Complete in Play Console (7 December 2026):** All **178** available countries and regions are targeted for the closed testing track.
- **Unverified:** Installability and behaviour of Play-generated APKs. The draft still needs testers before rollout.
- **Verify:** Select testers, finish the closed testing release, then inspect and install Play-generated APKs. Retain a secure backup of the upload key.

### 9. Lifecycle and 16 KB device testing — unverified

- **Complete in source only:** `TrackerActivity.onResume()` contains ad-return recovery; `game.cpp` handles SDL focus loss/gain and audio suspension/resumption.
- **Complete for benchmark on emulator (6 November 2026):** Installed the API 36 Google APIs 16 KB ARM64 system image and created `AngelBalls_API36_16K`. `adb -s emulator-5556 shell getconf PAGE_SIZE` returned **`16384`**. The benchmark APK installed, launched, and rendered the game. Sending the app to Home and reopening it kept the same process alive and rendered gameplay again.
- **Unverified:** Screen lock, rotation where applicable, ad return, audio, save state, EGL context recovery, extended play, and behaviour of a signed release build or physical 16 KB device. The emulator run alone does not complete the lifecycle checklist item.
- **Verify:** Run those cases on release-like builds, including a 16 KB page-size environment; check `adb shell getconf PAGE_SIZE` returns `16384`, monitor logcat and confirm play resumes without lost rendering or progress.

### 10. Privacy and Play declarations — unverified

- **Complete in source only (6 December 2026):** Android requests updated Google UMP consent information at each launch, presents a required form, and gates Mobile Ads initialisation, loading and showing on `canRequestAds()`. Settings shows **Ad privacy choices** when UMP requires it and always exposes the hosted privacy policy. The benchmark APK and signed AAB compile with these changes. This follows the iOS consent pattern, but Android has no Apple ATT prompt.
- **Complete in source only:** The manifest declares vibration, and Gradle includes Google Mobile Ads; `docs/ads-config.md` describes ad ID configuration.
- **Unverified:** The Android AdMob app's consent message must be configured and published separately from the iOS message. On-device consent, refusal, reopening privacy choices, ad return, data collection, Play Data safety form, ads declaration, target audience and permission disclosures have not been verified. The owner's iOS privacy audit found AdMob was the only external service reported to receive player data; verify the Android build separately before making Play declarations.
- **Verify:** Audit SDK and game data flows in a signed build, publish the Android AdMob consent message, exercise consent and refusal on a device, then match Play Console declarations to the observed behaviour.

### 11. Play testing and production readiness — unverified

- **Complete in Play Console (7 December 2026):** A version 2 bundle is saved in the closed testing draft, and all 178 available countries and regions are targeted. Play previously reported missing countries and testers; the country selection is now complete. The missing deobfuscation file is a separate warning; this build does not enable R8/ProGuard minification.
- **Unverified:** Closed testing rollout, pre-launch report, device coverage, production ads, crash/ANR review and release approval.
- **Verify:** Upload the signed AAB to a test track, install its Play-generated APKs, complete a device test matrix, resolve Console findings, and verify release configuration before promoting it.
