## Rejection of 5 December 2026, Build 40

App Review rejected Build 40 (version 1.1) on an iPhone 17 Pro Max and an iPad Air 11-inch (M3) under three guidelines. The next build answers all three.

- Guideline 4 (Design), crowded layout on iPad: the app is now iPhone-only (`supportsTablet: false`). On iPad it runs in iPhone compatibility mode, so every screen keeps the phone layout it was designed for. The app has never been released, so iPad support can still be removed.
- Guideline 3.1.2(c), calculated monthly price shown more clearly than the billed amount: each plan card now shows the billed amount, such as "€59.99/year" and "€9.99/month", as its largest price. The per-month figure for the yearly plan is gone from the paywall, the Glow AI free-limit screen and the Plan screen. Paywall titles no longer lead with the free trial; the trial appears only in the smaller subtitle, plan line and button.
- Guideline 5.1.1(iv), microphone primer: the button now reads "Continue" and always goes on to the iOS permission prompt. The "Not now" button is gone. The Apple Health primer follows the same pattern.

### Reply to App Review

Hello App Review Team,

Thank you for the detailed review of Build 40. We have addressed each issue in the new build.

Guideline 4: The app is now designed for iPhone only. On iPad it runs in iPhone compatibility mode, so the layout matches the iPhone layout that the screens were designed for.

Guideline 3.1.2(c): Each subscription option now shows its billed amount, for example the yearly price per year and the monthly price per month, as the largest and most prominent price. We removed the calculated monthly price for the yearly plan, and free-trial information now appears in a smaller, subordinate position.

Guideline 5.1.1(iv): The explanation shown before the microphone request now has a single "Continue" button, which always leads to the system permission request. There is no longer an option to dismiss or delay it. The Apple Health explanation works the same way.

Please let us know if you see anything further.

Regards,
Matthew Hill

---

## Latest submission: 27 November 2026, Build 40

Build 40 (binary 1.0.0) replaces Build 38 for iOS version 1.1. It answers the rejection of 25 November 2026 under Guideline 2.1(a), where the reviewer received an error message on login on an iPad Air 11-inch (M3).

Cause: the app's hosted backend project had been deleted, so every sign-in request failed. It was not an iPad layout or device fault.

What changed:

- The backend runs on a new Supabase project, `oijacqlseznugpixbgfj`. Build 40 is built against it.
- The App Review account was recreated with the same credentials that are in App Review Information. Its sign-in was verified against the production backend with the key that Build 40 ships. It is a new account, so it starts at onboarding and has no subscription, which leaves the full purchase flow available.
- Sign-up codes are sent from info@weareimpakt.com through Brevo. A test sign-up delivered a six-digit code.
- The RevenueCat webhook points at the new backend. A RevenueCat test event returned 200.
- The consent prompt, the legal screen and the help text name Anthropic for AI features and OpenAI for voice transcription. Build 39 still named OpenAI for everything, so it was replaced before review.
- Glow AI runs on the Claude API. Chat, the self-harm check, the chat summary and community screening passed live requests.

Not yet done when this was written: the account holder's sign-in check of Build 40 on an iPad through TestFlight.

### Reply to App Review

Hello App Review Team,

Thank you for the report on Build 38. The login error was caused by an outage of our backend service, which made every sign-in request fail on all devices. It was not specific to iPad.

We have restored the service and submitted Build 40, which connects to it. We verified sign-in with the demo account from App Review Information against the production service. The demo account credentials are unchanged.

The demo account is a new account, so it opens at onboarding. It has no active subscription, so Premium Monthly and Premium Yearly can be reviewed from the Premium screen.

Please let us know if you see anything further.

Regards,
Matthew Hill

---

## Latest submission — 3 November 2026, Build 27

Submitted four items together for App Review: iOS version 1.1, binary 1.0.0 (27), Premium Monthly, Premium Yearly, and the Premium subscription group. Apple confirmed “4 Items Submitted”.

Submission: https://appstoreconnect.apple.com/apps/6760898488/distribution/reviewsubmissions/details/4aef8d08-972d-4e56-8222-f5d7d7105b87

Build 26 was withdrawn by the developer solely to replace the binary. Reviewer notes now describe Build 27 onboarding, assessment selection, microphone recovery and keyboard improvements. Previous Build 23 physical-device evidence remains explicitly identified as historical. Existing automatic release setting was preserved. Build 27 is also distributed through TestFlight. The review monitor now targets this replacement submission.

Apple Developer account still displayed an updated license agreement notice with a November 13 deadline. Its review page was opened for the Account Holder; no agreement was accepted by the agent. It did not prevent this submission.

TestFlight feedback was reconciled into [25 project tasks covering all 42 screenshot reports](specs/testflight-feedback-2026-11-03/README.md), with current dispositions added to the seven historical tasks. Device verification remains outstanding where stated.

---

# Inner Glow App Review reply — Build 23

## Latest submission — 3 November 2026

Apple confirmed **4 Items Submitted** for version 1.1 with binary version 1.0.0, Build 26: the app, Premium Monthly, Premium Yearly and the Premium subscription group.

Submission: https://appstoreconnect.apple.com/apps/6760898488/distribution/reviewsubmissions/details/75ce3a9c-2490-4a09-86f4-9a195aca7b2b

Build: https://expo.dev/accounts/matthill8286/projects/innerglow/builds/875ae804-066e-44e1-9ecb-161c8d71b217

The production provisioning profile was regenerated for HealthKit. The missing NSHealthUpdateUsageDescription was added to app.json and verified in generated iOS configuration; the app continues to request read-only sleep access. Build 26 completed Apple upload processing successfully. Listing text, reviewer notes, eight iPhone screenshots and subscription review screenshots were updated for the current app. Previous lifetime purchases remain supported, but lifetime is not offered as a new purchase in this build.

Confirmation: ../release-assets/build-26/app-review/submitted-build26.png

## Earlier submission record

App Store version 1.1 with Build 23 (binary version 1.0.0) was submitted on 17 October 2026. Apple confirms Waiting for Review for all four items: app version, Premium Monthly, Premium subscription group and Premium Lifetime. Submission ID: 6cfc2ec2-57ef-43e6-a878-6852619ff802.

## Verified preparation

- Build 23 finished EAS build and delivery to Apple.
- TypeScript, lint and all 52 automated tests passed.
- The account holder reported successful physical TestFlight checks for Restore Purchases, persistent Premium access, notifications, ringing alarm and account deletion.
- The previous review login had been deleted. It was recreated using its existing credentials, and its login was verified. Review access lasts through 15 November 2026.
- Current monthly and lifetime paywall screenshots were captured from Build 23 on the physical iPhone and uploaded to both purchase products. Product review notes are saved.
- Premium Monthly, the Premium subscription group, Premium Lifetime and app version 1.1 (Build 23) were submitted together and show Waiting for Review.
- The App Store description now states the current free/Premium access rules.
- Physical iPhone deletion was recorded in Build23-Account-Deletion.mp4 and attached in App Review Information. Backend removal of the disposable auth account and profile was verified. The separate App Review login was verified again on 17 October and remains valid.

## Reply to attach with completed evidence

Hello App Review Team,

Build 23 replaces Build 11 for Inner Glow version 1.1.

The iOS Premium screen uses Apple In-App Purchase through StoreKit and RevenueCat. It offers innerglow_premium_monthly (one-month auto-renewable subscription) and innerglow_premium_lifetime (non-consumable one-time purchase). It displays localized Apple prices, native Apple purchase controls, Restore Purchases, renewal information, subscription management, Terms of Use and Privacy Policy. The iOS purchase flow does not direct users to external checkout.

The seven-day app trial does not automatically start a paid subscription. Core mood and sleep logging, text journaling, existing conversation history, breathing, grounding, alarms and reminders remain free. New AI replies, AI analysis, personalised AI suggestions and voice transcription require a trial or Premium.

The account holder verified restore, persistent Premium access, notifications, the ringing alarm and account deletion using Build 23 on a physical iPhone.

Account deletion is available from Profile > Delete Account. The supplied review login has access through 15 November 2026. Please use a disposable account when testing deletion so the review login remains available.

AI features require explicit consent before sending relevant information to OpenAI. Consent can be withdrawn in Profile > AI Privacy. Freud Score is a personal wellness progress indicator, not a medical assessment. The microphone is used for optional voice journals, and transcription requires separate AI-sharing consent. Community posts and comments include reporting and blocking controls.

Support: https://inner-glow-wellness.bushy-lynx-1749.chatgpt.site/support/
Privacy: https://inner-glow-wellness.bushy-lynx-1749.chatgpt.site/privacy/
Terms: https://inner-glow-wellness.bushy-lynx-1749.chatgpt.site/terms/

Thank you,
The Inner Glow team

## Submission evidence

The review notes and physical-device deletion video were saved in App Review Information. Both product review screenshots were uploaded. All four submitted items show Waiting for Review. The reply text above is retained as a reference; it was not separately sent to the old removed submission.

https://appstoreconnect.apple.com/apps/6760898488/distribution/reviewsubmissions/details/6cfc2ec2-57ef-43e6-a878-6852619ff802

Evidence: ../release-assets/build-23/app-review/submitted-build23.jpg. Review credentials remain private.
