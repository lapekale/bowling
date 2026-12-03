# Angel Ball iOS App Privacy audit

Status: **Published in App Store Connect** (verified 2 December 2026). This file is the repository record of the answers entered, the source for each answer, and questions still open. Update it whenever the questionnaire changes.

## Answers entered in App Store Connect on 1 December 2026

| Question | Answer saved | Evidence / limitation |
| --- | --- | --- |
| Do you or your third-party partners collect data? | **Yes** | Google Mobile Ads and User Messaging Platform collect data off device. |
| Which data types? | **Coarse Location; Device ID; Product Interaction; Advertising Data; Crash Data; Performance Data; Other Diagnostic Data** | These seven types appear in the Google Mobile Ads 12.14.0 Release privacy manifest; UMP's types are a subset. Locally saved progress and tracker songs are not transmitted by the inspected game code. |
| Coarse Location purposes | **Third-Party Advertising; Developer’s Advertising or Marketing; Analytics; App Functionality** | First three appear in the Google Mobile Ads manifest; App Functionality appears in UMP's manifest. |
| Coarse Location linked to identity? | **Yes** | Google Mobile Ads marks this type linked; UMP's separate collection is unlinked. The combined App Store answer reflects the linked use. |
| Coarse Location used for tracking? | **No** | Both archived SDK manifests mark this type as not used for tracking. |
| Device ID purposes | **Third-Party Advertising; Developer’s Advertising or Marketing; Analytics** | Google Mobile Ads Release privacy manifest. |
| Device ID linked to identity? | **Yes** | Google Mobile Ads Release privacy manifest. |
| Device ID used for tracking? | **Yes** | Google Mobile Ads Release privacy manifest marks Device ID as tracking. This disclosure is published, and the app uses the ATT route. |
| Product Interaction purposes | **Third-Party Advertising; Developer’s Advertising or Marketing; Analytics; App Functionality** | First three appear in Google Mobile Ads' manifest; App Functionality appears in UMP's manifest. |
| Product Interaction linked to identity? / used for tracking? | **Yes / No** | Google Mobile Ads marks it linked and not tracking; UMP marks its collection unlinked and not tracking. |
| Advertising Data purposes | **Third-Party Advertising; Developer’s Advertising or Marketing; Analytics** | Google Mobile Ads Release privacy manifest. |
| Advertising Data linked to identity? / used for tracking? | **Yes / No** | Google Mobile Ads Release privacy manifest. |
| Crash Data purposes | **Analytics** | Google Mobile Ads Release privacy manifest. |
| Crash Data linked to identity? / used for tracking? | **No / No** | Google Mobile Ads Release privacy manifest. |
| Performance Data purposes | **Third-Party Advertising; Developer’s Advertising or Marketing; Analytics; App Functionality** | First three appear in Google Mobile Ads' manifest; App Functionality appears in UMP's manifest. |
| Performance Data linked to identity? / used for tracking? | **No / No** | Both archived SDK manifests mark it unlinked and not tracking. |
| Other Diagnostic Data purposes | **Third-Party Advertising; Developer’s Advertising or Marketing; Analytics** | Google Mobile Ads Release privacy manifest. |
| Other Diagnostic Data linked to identity? / used for tracking? | **No / No** | Google Mobile Ads Release privacy manifest. |

All seven per-type questionnaires are saved and published in App Store Connect. Its product page preview shows Device ID under **Data Used to Track You**, Device ID, Coarse Location and Usage Data under **Data Linked to You**, and Diagnostics under **Data Not Linked to You**. The page showed **Published** on 2 December 2026. The exact build 11 ATT and ad flow remains to be checked on device.

## Tracking approach for the next build

On 1 December 2026, the owner initially chose to avoid an ATT prompt, then chose the ATT route after we confirmed Google would not attest that this SDK configuration avoids all Apple-defined tracking. The current source requests ATT permission **after the UMP consent form and before starting Google Mobile Ads or loading ads**. If ATT is allowed, the app removes its limited-ads override and lets UMP choices govern ad requests. If ATT is denied or unavailable, the app requests limited ads, disables Google publisher first-party ID, and disables publisher privacy personalisation. Google's [iOS global settings](https://developers.google.com/admob/ios/global-settings), [privacy strategies](https://developers.google.com/admob/ios/privacy/strategies), [targeting guide](https://developers.google.com/admob/ios/targeting) and [IDFA guide](https://developers.google.com/admob/ios/privacy/idfa) describe these controls and the IDFA behaviour. The iPhoneOS Release build and signed build 10 archive succeeded, with the tracking usage text in the packaged Info.plist and a weak AppTrackingTransparency framework link. Build 10 uploaded to App Store Connect, completed processing and export compliance, and was added to Internal Testing. The owner reported that Apple's “Allow Angel Ball to track your activity” prompt appeared on the second launch, that tracking was enabled, and later that they tested “Do Not Allow” and the game continued working. They did not state the build used for the refusal test or confirm ad behaviour. The first-launch sequence and resulting ad behaviour remain unverified. Build 11 adds a retry for an inconclusive permission result when the app is active; its signed archive uploaded successfully and App Store Connect showed it as Processing.

**Disclosure:** The published App Store Connect Device ID answer remains **used for tracking**, matching the SDK manifest and the authorised ATT path. Keep that answer. Test that the ATT prompt appears after UMP, that refusal still allows eligible limited ads without IDFA, that an allowed choice permits ads according to UMP consent, and that later changes in iOS Settings are respected. Apple's [User Privacy and Data Use guidance](https://developer.apple.com/app-store/user-privacy-and-data-use/) requires ATT permission for tracking.

**AdMob account setting observed:** Settings → Account → Programmatic limited ads was **On** on 1 December 2026. Google says this account-wide option can use fraud detection-only cookies and local storage and enables additional demand. It was left unchanged because changing it would also affect the Android app. The setting does not by itself answer whether Apple-defined tracking occurs; confirm ad requests and partner behaviour for the iOS app.

## Evidence checked

- The owner confirmed that AdMob is the only external service they use to receive player data. No separate analytics, crash reporting, cloud saves, leaderboard server or other ad network was reported.
- Game settings, progress and tracker songs are saved locally through `storage.h` and the tracker song file path. The inspected iOS source does not show an account or developer-operated data upload.
- The iOS project pins Google Mobile Ads 12.14.0 and User Messaging Platform 3.1.0. Build 7's signed archive contains both SDK privacy manifests.
- The archived Google Mobile Ads manifest declares **coarse location, device ID, advertising data, product interaction, crash data, performance data and other diagnostic data**. It marks coarse location, device ID, advertising data and product interaction as linked to the user. It marks device ID as used for tracking.
- The archived User Messaging Platform manifest declares **coarse location, performance data and product interaction**, all marked unlinked and not used for tracking, for app functionality.
- Google's [iOS data disclosure guidance](https://developers.google.com/admob/ios/privacy/data-disclosure) describes the SDK's possible collection. The current page covers a newer SDK version, so the pinned archive manifests are the closer evidence for this build.

## App Store Connect answer preparation

- **Does the app collect data?** Yes, because the embedded Google SDKs collect data even though the game does not require an account or upload saved progress.
- **Data types to declare:** Coarse location; device ID; advertising data; product interaction; crash data; performance data; other diagnostic data. Use the SDK manifest's linked and purpose values as the starting point when answering Apple's per-type questions.
- **Tracking:** Keep Device ID marked as used for tracking, consistent with the archived Google Mobile Ads manifest and the ATT route selected for this app. Verify the final ad configuration and permission behaviour before publication.
- **Data retained only on device:** Settings, progress and tracker songs are not included in this collection list on the evidence inspected. Recheck if a new online feature is added.
- **Other categories:** No evidence of collecting contact details, financial details, precise location, health data, contacts, photos or audio recordings was found in the inspected iOS game paths. Do not add them without evidence; revisit if SDK configuration or game features change.

## Required before publication

1. Verify build 11's first-launch ATT sequence, the allowed and refused paths, and later iOS Settings changes on device.
2. Match the final App Store Connect answers to the actual signed submission build and SDK privacy report.
3. Review the completed answers with the owner before publishing the App Privacy label.

Sources: [Apple App Privacy Details](https://developer.apple.com/app-store/app-privacy-details/), [Apple User Privacy and Data Use](https://developer.apple.com/app-store/user-privacy-and-data-use/), [Google Mobile Ads data disclosure](https://developers.google.com/admob/ios/privacy/data-disclosure).
