# Angel Ball iOS 1.0.1 — App Store submission

Version 1.0.1 (build 14) was submitted to App Review on 21 December 2026. App Store Connect shows **Waiting for Review**, submission ID `da175408-8c43-4f37-a53c-b20f44f31af1`. The owner tested build 14 in TestFlight, reported that it works well, and saw a proper ad in the shop. The previous review's video attachment did not carry over; the saved reviewer notes do not claim it is attached.

## What's New (public)

Improved match stability when closing the music tracker during an opponent's turn. The ball shop now shows its optional gold reward card only when a rewarded ad is ready. Frame rate is capped at 60 fps, including when the iPad app runs on a Mac. The starting ad credit balance and maximum are now 10.

## App Review notes (private)

Angel Ball remains a single-player bowling game with no account or in-app purchases. This update addresses a match progression issue that could occur after closing the in-game music tracker during an opponent's throw. It also changes the optional rewarded-ad card in the ball shop so it appears only when the ad SDK reports a ready ad, caps native rendering at 60 fps, and changes the starting and maximum match ad credit from 20 to 10.

The rewarded ad is optional. If AdMob has no ad ready, the gold reward card is hidden and normal gameplay and shop purchases remain available. A reward is granted only after the ad SDK reports that the player earned it. The app requests consent through Google's User Messaging Platform before requesting ads and requests Apple's tracking permission where applicable. Refusing tracking does not prevent play.

No reviewer sign-in or sample data is needed. To inspect the optional reward, launch the game, open **Balls**, and view the shop. The gold card appears only if a rewarded ad is available and the daily and restock limits allow another reward. Ad availability may vary by region and time.

## Submission checks

- [x] Owner tested the signed build 14 in TestFlight and reported that it works well; a proper ad appeared in the shop. Specific tracker and Mac frame pacing observations were not separately reported.
- [x] The uploaded archive is build 14, version 1.0.1, and was built from the source containing the 10-credit policy and intended fixes. Individual behaviour remains subject to device testing and App Review.
- [x] Saved `https://angelball-support.netlify.app/` as the Marketing URL in version 1.0.1. The site's root `/app-ads.txt` was verified live earlier with the AdMob publisher line.
- [x] Submitted version 1.0.1 (14) to App Review; status is Waiting for Review.
- [ ] Recheck the public App Store Developer Website link and AdMob app verification after release.
