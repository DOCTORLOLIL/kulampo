# Kulampo – Release checklist (updated 2026-12-01)

## Done ✅
- [x] Privacy policy (5 languages): https://kulampo.biz/privacy/
- [x] Terms of use (5 languages): https://kulampo.biz/terms/
- [x] Account deletion page for Google Play: https://kulampo.biz/delete-account/
- [x] In-app account deletion (Apple + Google requirement)
- [x] Report + block on all user content (Apple requirement)
- [x] Links to privacy / terms / accessibility statement in Profile, and "you agree" line on sign-in
- [x] App name "Kulampo" (Android label + iOS bundle name)
- [x] Release signing reads android/key.properties (falls back to debug keys)
- [x] Icon-only buttons have tooltips; post photos have screen-reader labels

## Still needed before the stores ⏳
- [ ] **App icon**: replace temporary icon (it shows Facebook/Instagram/YouTube/TikTok logos — stores reject this)
- [ ] **Upload key**: create android/upload-keystore.jks + android/key.properties (never commit them)
- [ ] Build an **App Bundle** for Play: `flutter build appbundle --release`
- [ ] Google Play Console account ($25 once) + store listing: short/long description (5 languages), screenshots, feature graphic 1024x500
- [ ] Play "Data safety" form: email, phone, name, photos, user content, messages; location used on device only; data encrypted in transit; users can delete
- [ ] Content rating questionnaire (user-generated content + chat → moderation exists)
- [ ] Apple: developer account ($99/yr), Sign in with Apple (required because Google sign-in exists)
- [ ] Google sign-in: production OAuth client + SHA-1 of the upload key
- [ ] Supabase: turn "Confirm email" back ON, custom SMTP for auth emails
- [ ] SMS provider in Supabase + set requirePhoneVerificationForArtists = true
- [x] Push notifications (Firebase, Android) — iOS needs APNs key later
- [ ] TalkBack test on main screens (fan + artist menus), large font size test
- [ ] Check all 5 languages incl. RTL (he, ar)
- [ ] Remove test data (test posts / events / group messages) from the database
- [ ] QR / download page: switch to store links when published (appDownloadUrl in lib/app_state.dart)
- [ ] Contact email ceo@kulampo.biz: set up Cloudflare Email Routing + Gmail "Send mail as"
- [ ] Optional: lawyer review of privacy policy / terms before monetization (ads, promotion tools)

## iPhone (branch: ios)
- [x] Login callback URL scheme, permission texts in 5 languages, iPhone-only target, automatic build check (.github/workflows/ios.yml)
- [ ] Apple developer account: signing, TestFlight, test on a real iPhone
- [ ] Sign in with Apple (also listed above)
- [ ] Push: iOS app in Firebase, GoogleService-Info.plist, APNs key, Push capability. Until then the app works without push on iPhone
- [ ] New app icon: run `dart run flutter_launcher_icons` on this branch too
- [ ] Check on a device: Google login returns to the app, YouTube player fullscreen, map, photo upload
- [ ] Native speaker check of the Arabic, French and Russian permission texts
- [ ] VoiceOver test on main screens
