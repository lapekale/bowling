# iOS release readiness

**Completion: 44% (4 of 9 checklist items verified complete).** Count only checked top-level items; incomplete, failed and unverified items count as zero. TestFlight build 2 crashed on first launch. Version 1.0, build 3 fixes the identified Jolt configuration mismatch and ran on the connected iPhone. Build 5, containing the revised credits, was added to Internal Testing and the tester reported that the game looked good on the iPhone. Build 6 replaces the technical greeting with a welcome and objective in all four languages; it was added to Internal Testing on 1 December 2026. The tester subsequently reported positive testing on the iPhone; the exact installed build number and full device test matrix remain unverified.

**Latest release update (21 December 2026):** The owner tested version 1.0.1, build 14 in TestFlight, reported that it works well, and saw a proper shop ad. Version 1.0.1 (14) has been submitted to App Review and is **Waiting for Review** under submission ID `da175408-8c43-4f37-a53c-b20f44f31af1`. The final review decision and public update remain pending. The owner did not separately report the tracker and Mac frame pacing checks.

## Checklist

- [x] Xcode and iOS SDK release build — **complete locally**
- [x] ARM64 device build output — **complete for Release archive**
- [x] SDL2 static integration — **complete for Release archive**
- [x] Distribution signing, archive and upload — **complete per Xcode**
- [ ] App and SDK privacy manifests — **unverified**
- [ ] Privacy, ads and App Store declarations — **unverified**
- [ ] Lifecycle and device testing — **tester reports background and lock tests passed; remaining cases unverified**
- [ ] TestFlight installation and testing — **positive iPhone test reported; exact build and full matrix unverified**
- [ ] App Store release readiness — **unverified**

## Detailed items and verification criteria

### 1. Xcode and iOS SDK release build — complete locally

- **Complete:** Xcode 26.2 produced a successful `Release` archive for `generic/platform=iOS` on 29 November 2026 at `build/ios/AngelBall-build3.xcarchive`. On 3 December, an unsigned Release build succeeded with the deployment target raised to iOS 15.0; its `Info.plist` reports `MinimumOSVersion` 15.0.
- **Complete:** App Store Connect finished processing build 3 and lists it as Testing in the Internal Testing group.
- **Complete locally on 3 December 2026:** Xcode 27.2 built the unsigned Release app successfully after SDL2 and Jolt were rebuilt. The resulting app reports `DTSDKName` `iphoneos27.2` and `MinimumOSVersion` `15.0`. Apple's SDK and deployment warnings remain unverified for a new upload.
- **Bluetooth warning:** SDL's optional HIDAPI controller component was disabled in `Makefile.ios` and the unused CoreBluetooth framework link was removed. The unsigned Release executable has no CoreBluetooth dynamic link or unresolved `CBCentralManager`/`CBPeripheral` symbols. A new upload is needed to confirm Apple's ITMS-90683 warning is gone.
- **Verify:** Check the uploaded build's processing status and warnings in App Store Connect, then repeat the archive with Xcode 27 and validate the new upload before the April 2027 requirement.

**After-reboot handoff (3 December 2026):** The owner started a macOS update and will report when it finishes. Before the reboot, `sw_vers` still showed 26.3 and `/Applications/Xcode.app` was absent. IntelliJ IDEA CE, iMovie, Xcode 26.2, and generated user Xcode/simulator data were removed; the last free-space check showed about 97 GiB. The bowling source, signing settings, and current App Store Connect build 11 were not removed or changed. After reboot, check the installed macOS version (Xcode 27 requires macOS 26.6 or later), install Xcode 27, select it with `xcode-select`, rebuild SDL2/Jolt and the iOS app, then verify `MinimumOSVersion`, `DTSDKName`, and absence of CoreBluetooth symbols. Do not treat build 11 as updated: a new archive and upload would be required for Apple's delivery warnings to be rechecked.

**Current local state (3 December 2026):** macOS 27.2.1 and Xcode 27.2 are installed. SDL2, Jolt and the unsigned Release app were rebuilt. The owner reported no ads and no golden shop card in TestFlight. The shop previously hid the reward card whenever the rewarded ad was not loaded; iOS ad loads had no scheduled retry after a load error. The local source now keeps the offer visible with a disabled action while the ad is unavailable and retries failed interstitial and rewarded loads after 60 seconds. Production ad fill and consent behaviour still need testing on a signed device build.

**Build 12 (3 December 2026):** Signed archive created with Xcode 27.2 and uploaded successfully to App Store Connect. The archived app reports build 12, `iphoneos27.2`, minimum iOS 15.0, bundle ID `dev.luke10x.angelball` and signing team `5ZNBB58RYW`. Processing completed; the same no-custom-encryption answer used for earlier builds was saved, and App Store Connect shows build 12 as **Testing** in the Internal Testing group. Device installation and ad testing remain pending. The upload reported missing dSYMs for the packaged Google ad frameworks, which does not establish an app launch failure. Build 12 has not been submitted to App Review.

**Build 12 failure and build 13 fix (3 December 2026):** The owner reported that TestFlight build 12 closed immediately. Five iPhone crash reports for build 12 show `SIGTRAP` in `___UIApplicationEvaluateRuntimeIssueForNoSceneLifecycleAdoption_block_invoke`, before game startup. Apple's iOS 27 SDK requires the scene lifecycle; the existing `UIApplicationSceneManifest` had no scene configuration and SDL2 2.30.8 used the legacy app lifecycle. Added a scene configuration, patched SDL2 to create its window within the active `UIWindowScene`, and made the SDL app delegate supply the scene configuration and start the game after scene connection. The signed Release fix installed and launched on the owner's iPhone; the owner confirmed the game screen was interactive. The SDL patch is saved at `patches/sdl2-ios27-scenes.patch` and applied by `make -f Makefile.ios sdl2`. Build 13 was archived and uploaded successfully; App Store Connect shows it as **Testing** in the Internal Testing group after the same no-custom-encryption answer used for earlier builds was saved. Build 13 is not submitted to App Review. **Verify:** install build 13 through TestFlight and repeat launch, background/foreground, ads and shop tests.

### 2. ARM64 device output — complete for Release archive

- **Complete:** `lipo -info` reports `arm64` for the archived `Angel Ball.app/Angel Ball` executable. `Makefile.ios` sets `CMAKE_OSX_ARCHITECTURES=arm64` for SDL2 and Jolt.
- **Complete locally:** Build 3 installed directly through Xcode's device tools on an iPhone 14 Pro Max running iOS 27.2.1, launched and reached the game screen.
- **User-reported:** The game looked good on the iPhone after the latest TestFlight update. The exact installed build number was not stated.
- **Unverified:** Full behaviour of the uploaded build through TestFlight.
- **Verify:** Install it through TestFlight, launch it and check gameplay and ads on device.

### 3. SDL2 integration — complete for Release archive

- **Complete:** `Makefile.ios` builds SDL2 as a static iOS library; the Xcode project links `-lSDL2` and `-lSDL2main`, and the Release archive linked successfully after ImGui was removed.
- **Unverified:** SDL2 lifecycle behaviour in the uploaded build.
- **Verify:** Install through TestFlight and test launch, controls, audio, backgrounding and foregrounding.

### 4. Distribution signing, archive and upload — complete per Xcode

- **Complete:** The project uses automatic signing with team `5ZNBB58RYW` and bundle ID `dev.luke10x.angelball`. `xcodebuild archive` succeeded for version 1.0, build 3; `xcodebuild -exportArchive` with App Store Connect upload destination reported `Uploaded ios-project` and `EXPORT SUCCEEDED` on 29 November 2026. App Store Connect lists build 3 as Testing in the Internal Testing group. Build 2 was removed from that group.
- **Complete for build 5:** `xcodebuild archive` and App Store Connect upload succeeded on 30 November 2026. App Store Connect shows build 5 as Ready to Submit after export compliance was completed and added it to Internal Testing on 1 December 2026.
- **Complete for build 6:** The updated greeting archive and upload succeeded on 1 December 2026; App Store Connect processed it, recorded the export compliance answer and added it to Internal Testing.
- **Complete for build 7:** The consent-flow archive and App Store Connect upload succeeded on 1 December 2026. App Store Connect processed the build, recorded the export compliance answer and added it to Internal Testing. First-launch consent behaviour on device remains unverified.
- **Complete for build 8:** The archive and App Store Connect upload succeeded on 1 December 2026. Build 8 adds the in-game Privacy policy button. App Store Connect processed it, the export compliance answer was saved, and the build was added to Internal Testing. The owner installed build 8 and reported that the button did nothing.
- **Complete for build 9 distribution:** The archive and App Store Connect upload succeeded on 1 December 2026. Build 9 opens the policy URL through UIKit on the main thread and logs an open failure. App Store Connect processed the build, its export compliance answer was saved, and it was added to Internal Testing. The owner confirmed that Settings → Privacy policy opens the page on the iPhone.
- **Complete for build 10 distribution:** The ATT flow archive and App Store Connect upload succeeded on 1 December 2026. Apple processed the build, its export compliance answer was saved, and build 10 was added to Internal Testing with test instructions. The owner saw Apple's tracking prompt on the second launch and reported that tracking was enabled. First-launch presentation and ad behaviour remain unverified.
- **Complete for build 11 distribution:** The signed archive and App Store Connect upload succeeded on 1 December 2026. Apple finished processing it, the export compliance answer was saved, and build 11 was added to Internal Testing. The build is selected for App Store version 1.0. On 2 December 2026, the owner reported that the tested app works well; the message did not restate the installed build number.
- **User-reported:** The game looked good on the iPhone after the latest TestFlight update; the exact installed build number was not stated. Apple's final public release validation remains unverified. The archive's signing identity was Apple Development; Xcode handled export/upload signing automatically.
- **Warning:** Xcode reported missing dSYMs for Google Mobile Ads and User Messaging Platform frameworks. Upload succeeded, but those frameworks may have less useful crash symbolication.
- **Verify:** Check the build under TestFlight in App Store Connect, resolve any processing or compliance issues, and install the processed build on device.

### 5. App and SDK privacy manifests — unverified

- **Complete in build 6 archive:** Both `GoogleMobileAds.framework` and `UserMessagingPlatform.framework` contain `PrivacyInfo.xcprivacy` in the archived app.
- **Unverified:** Whether the game itself requires a privacy manifest, whether all SDK manifests are present in the final archive, and whether required-reason API declarations are accurate. No app-level `PrivacyInfo.xcprivacy` was found under `ios-project`.
- **Verify:** Audit app and SDK API usage against current Apple requirements; add an app manifest if needed, then inspect the signed archive's merged privacy report and resolve validation warnings.

### 6. Privacy, ads and App Store declarations — unverified

- [x] Put the iOS privacy policy in `docs/privacy.html` and have the Emscripten `main` build copy it to `build/emscripten/www/privacy.html` before packaging `bowling.zip`. This uses the existing Netlify hosting for the publicly accessible Emscripten game; it does not require a separate policy website.
- [x] Upload the rebuilt `www` folder to Netlify and open `https://angelballs.netlify.app/privacy.html` to verify that the policy, its Google links and the public contact address are visible. The owner uploaded `www`, and the live page was checked on 1 December 2026.
- [x] Save the live policy URL for the **iOS** AngelBalls app in AdMob. Save the English European regulations message as the `Angel Ball iOS consent` draft with Consent, Do not consent and Manage options; do not select the Android app inadvertently.
- [x] Add `https://angelballs.netlify.app/privacy.html` to Angel Ball's App Store Connect → App Privacy → Privacy Policy URL. The saved value and published App Privacy answers were visible on 2 December 2026.
- [x] Publish the `Angel Ball iOS consent` message in AdMob and verify its status changes to Published. The owner reported publication; AdMob displayed Published on 1 December 2026. The message's wording, languages, regional targeting and ad partner settings still need review, including the preview's 212 partners and possible precise geolocation use.
- [x] Link the released iOS app's App Store listing in AdMob. The iOS AdMob app ID ending `8933832565` now shows App Store ID `6838141107`; the Android app remains separate and unlinked.
- [x] Publish the iOS AdMob publisher line at `https://angelball-support.netlify.app/app-ads.txt`. The live file shows the exact line requested by AdMob.
- [ ] Add `https://angelball-support.netlify.app/` as the iOS App Store Marketing URL (the public Developer Website link) in the next app version, then release it and recheck AdMob verification. Version 1.0 has an empty, locked Marketing URL. AdMob still shows `Requires review` and `Limited ad serving`; a recheck after the file upload did not verify the app. Production ad fill is unverified.
- [ ] Complete build 7 consent and ad testing through TestFlight. A screenshot from the owner shows the published `Angel Ball` consent form on the iPhone while using a German VPN, with Consent, Do not consent and Manage options visible. The owner subsequently reported that the consent choices and Settings privacy option worked. Ad eligibility, rewarded payout and return from an interstitial remain unverified. The screenshot does not establish production ad fill.
- [x] Make the iOS Settings → Privacy policy button open the live Netlify URL on device. The four-language button reached build 8, but the owner reported that tapping it did nothing. Build 9 changes the opener to UIKit on the main thread; the owner confirmed the page opens on the iPhone.
- [x] Publish the revised children section of `docs/privacy.html` through the Emscripten `www` upload. On 1 December 2026, the live Netlify policy displayed the intended teen and adult audience wording, and the live `version.json` reported build 3684, matching the completed local build.
- [ ] Upload the revised ATT paragraph of `docs/privacy.html` through the new Emscripten `www` folder and verify it on Netlify. The full browser build succeeded locally as version 3686, and `build/emscripten/www/privacy.html` matches the source; the public page is still the earlier version until uploaded.
- [x] Publish Apple's App Privacy data collection questionnaire. All seven data types and their per-type purpose, linkage and tracking answers were saved and published. App Store Connect showed **Published** on 2 December 2026. `docs/ios-app-privacy-audit.md` records the answers and SDK-manifest evidence. Device ID remains declared as used for tracking. Build 11 is processed, assigned to Internal Testing and selected for App Store version 1.0; its archive contains both Google SDK privacy manifests and the ATT purpose string. The owner tested the ATT prompt in build 10, including “Do Not Allow”; the exact build 11 device flow remains unverified.

- **Complete in source only:** `ios-project/ios-project/Info.plist` contains AdMob application ID placeholders and a `SKAdNetworkItems` entry; `docs/ads-config.md` describes Debug sample IDs and Release production IDs. `ios-project/ios-project/main.mm` starts Google Mobile Ads and requests interstitial and rewarded ads.
- **Earlier gap:** Build 6 started and loaded ads without a User Messaging Platform consent request. No App Tracking Transparency request was found in the iOS app source.
- **Implemented in build 7 source:** The iOS app requests updated UMP consent information on launch, presents a required form, requests ads only when `canRequestAds` is true, and exposes Ad privacy choices in Settings when UMP requires it. The Release archive succeeds. The message must still be configured and published in AdMob; on-device consent and ad behaviour remain unverified. ATT applicability still needs review.
- **Privacy policy live:** The iOS policy piggybacks on the existing Netlify hosting of the Emscripten game. `docs/privacy.html` is copied into `build/emscripten/www/privacy.html` by the browser build and was present in the rebuilt ZIP. The owner uploaded `www`; the live `https://angelballs.netlify.app/privacy.html` page was opened and its content verified on 1 December 2026. Future Emscripten uploads must retain this file so the App Store and AdMob URL stays valid.
- **AdMob message:** The live privacy policy URL was saved for the iOS app. An English European regulations consent message named `Angel Ball iOS consent` was prepared with Consent, Do not consent (all regions) and Manage options choices. The owner later published it, and AdMob displayed Published. Its wording, languages and partner settings still need a final review.
- **Later observed:** AdMob displayed the iOS message as Published. The owner supplied a build 7 iPhone screenshot showing the Angel Ball consent form under a German VPN on 1 December 2026. The visible form proves delivery and presentation in that test; the selected choice, subsequent ad eligibility and interstitial fill remain unverified.
- **User-verified:** The owner reported that the game continued working after choosing “Do Not Allow” for tracking. The build used for this refusal test was not stated.
- **Unverified:** First-launch ATT presentation in build 11, ad behaviour after refusal, effect of later iOS Settings changes, publication of the revised privacy policy and production ad behaviour. The owner reported seeing the ATT prompt and enabling tracking in build 10 on the second launch. The App Privacy answers are published, and the age rating questionnaire is saved; see section 9.
- **Verify:** Audit actual data flows and SDK behaviour in a Release-configured build, implement any required consent/permission flow, and match App Store Connect answers and the public privacy policy to observed behaviour.

### 7. Lifecycle and device testing — build 3 launch verified; other cases unverified

- **Complete in source only:** `game.cpp` handles SDL window focus loss/gain and audio suspension/resumption. The inspected `AppDelegate.m` and `SceneDelegate.m` do not provide test evidence for scene restoration.
- **Failed in build 2:** Three device crash reports showed `SIGABRT` in `JPH::RegisterTypesInternal` during `Physics::physics_init`. The prebuilt Jolt library enabled `JPH_PROFILE_ENABLED`, `JPH_DEBUG_RENDERER`, `JPH_ENABLE_ASSERTS` and `JPH_OBJECT_STREAM`, while the Xcode Release target lacked those definitions. Jolt intentionally aborted on the mismatched feature ID.
- **Complete in build 3:** Added the matching Release definitions. Build 3 launched on the connected iPhone and reached the game screen; the tester confirmed it was interactive. The process remained running through startup.
- **User-reported on the current TestFlight install:** Switching to another app and returning, then locking and unlocking the iPhone, worked during gameplay; the tester reported the game, sound and progress remained usable. The exact installed build number was not stated.
- **Observed later:** When the app moved to the background, the device console reported repeated Metal command-buffer errors for GPU work submitted in the background, followed by signal 9. Investigate whether the render loop pauses promptly on backgrounding; this did not occur during the initial launch test.
- **Unverified:** Calls, audio route changes, ad return, memory pressure, rendering context recovery and saved progress on other supported iPhones/iPads. The earlier Metal console errors have not been independently rechecked in the current build.
- **Verify:** Run a signed device build through these cases, including termination/relaunch; confirm rendering, sound, controls and progress recover without crashes.

### 8. TestFlight installation and testing — iPhone launch reported; full test unverified

- **Available for testing:** Build 6 replaces the first-launch canvas instruction with a welcome and bowling objective in English, Lithuanian, Japanese and Chinese. App Store Connect shows it in Internal Testing.
- **User-reported:** Testing on the iPhone was positive after build 6 became available. The report did not state the installed build number or enumerate tested scenarios.
- **Unverified for build 6:** Exact installation version, first-launch greeting appearance and the full device test matrix. Confirm the build number in TestFlight, then check the greeting, gameplay and lifecycle cases.
- **Uploaded:** Version 1.0, build 5 contains the revised credits. `xcodebuild archive` and the App Store Connect upload both succeeded on 30 November 2026. The upload tool reported that the package was processing.
- **Complete for build 5:** App Store Connect finished processing the build. The export compliance answer was saved, and the build shows Ready to Submit and Internal Testing.
- **User-reported for latest update:** The game looked good on the iPhone after the TestFlight update. The exact installed build number was not stated.
- **Unverified for build 5:** Exact installed build number, feedback and a full device test.
- **Verify for build 5:** Confirm TestFlight shows build 5, inspect the revised credits and complete the device test matrix.
- **Complete for build 3:** The signed archive upload succeeded on 29 November 2026, and the locally installed build passed the initial launch test on device.
- **Failed in build 2:** The tester installed and launched build 2 through TestFlight; it closed immediately. The crash was symbolicated and fixed in build 3.
- **Verify:** Complete a TestFlight test matrix on supported devices and resolve reported crashes and review issues.

### 9. App Store release readiness — unverified

- [x] Save the App Store Connect age rating questionnaire. On 1 December 2026, the finished Seraph, Malach, Thrones and Cherub Blender models were inspected. Their low poly figures wear covering outfits; some clothing and masks can read as suggestive. The questionnaire records **infrequent mature or suggestive themes**, **no sexual content or nudity**, and **no graphic sexual content or nudity**. Apple calculated 9+ and the rating was raised to **13+** for the intended teen and adult audience. App Store Connect displayed 13+ in 172 countries or regions, with regional equivalents elsewhere. Review these answers if finished game content changes.
- [x] Set the primary category to Games → Sports and record content rights as third-party content with necessary rights, because the app serves AdMob advertisements. App Store Connect saved both on 1 December 2026.
- [x] Attach build 11 to App Store version 1.0, save `https://angelballs.netlify.app/` as the support URL, mark sign-in as not required, and save the owner-approved public copyright line and private App Review contact.
- [x] Replace the App Store Connect support URL with `https://angelball-support.netlify.app/`. The owner reported publishing the dedicated support page on 3 December 2026; the new URL was saved for App Store version 1.0 before the build 13 submission. External live availability was not independently verified.
- [x] Capture a genuine 13-inch iPad Pro simulator gameplay image at 2064 × 2752 pixels and upload it to the iPad screenshot slot. The saved local copy is `docs/app-store/ipad-13-gameplay.png`; App Store Connect showed **1 of 10 App Screenshots** after upload. Both iPad simulators were shut down afterwards.
- [x] Set the App Store download price to free. The owner chose free with AdMob ads; App Store Connect showed a current $0.00 price schedule for 175 countries or regions on 2 December 2026.
- [x] Add version 1.0 with build 11 for App Review and submit it. App Store Connect accepted the submission on 2 December 2026 and showed **Waiting for Review** for iOS App 1.0 (11), submission ID `94102632-bba7-494a-b88d-2863ebdd630d`.
- [x] Fill Apple's requested written App Review information after the first submission was rejected under Guideline 2.1 (information needed). The saved private Notes field now covers the game's purpose and teen/adult audience, how to access its features, absence of accounts and paid content, locally stored tracker songs, Google AdMob/UMP and Apple ATT, regional ad/consent differences, and original game content. The old build 2 TestFlight crash is unrelated to this build 11 review request.
- [x] Attach the owner's original physical-iPhone screen recording, `ScreenRecording_12-02-2026 18-10-35_1.mov`, to App Review Information. The owner confirmed it still represents the typical flow for build 13; App Store Connect showed the attachment when build 13 was submitted.
- [x] Submit version 1.0 with build 13 after the owner approved the exact brief warning note and submission. App Store Connect showed **Waiting for Review** on 3 December 2026 for iOS App 1.0 (13), submission ID `94c70423-428f-477a-9d17-43cd5e4c1027`. The saved Notes say the app uses the iOS 27.2 SDK, targets iOS 15.0, omits unused SDL Bluetooth references, and fixes the iOS 27 scene lifecycle launch crash. Build 13's uploaded package status was **Complete**. The earlier build 11 submission was **Removed**.
- [ ] Confirm Apple approves the submission and the app becomes available on the App Store. Version 1.0 is set to release automatically after approval; review acceptance and public availability are pending.
- **Unverified:** Final metadata, screenshots, accessibility checks, in-app purchase/ad disclosures where applicable, and App Review acceptance. Export compliance was answered for the uploaded TestFlight builds; verify it again for the exact submission build.
- **Verify:** Complete and review the App Store Connect record, validate the exact submitted build and its privacy report, then confirm review acceptance before marking this complete.
