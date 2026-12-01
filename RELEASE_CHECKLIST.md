# Kulampo – Release checklist

- [ ] Replace default Flutter app icon and splash
- [ ] Replace demo home page (MyHomePage) with real screens
- [ ] Privacy policy + terms of use pages
- [ ] In-app account deletion (Apple requirement)
- [ ] Report / block buttons on all user content (Apple requirement)
- [ ] TalkBack test on main screens
- [ ] Link to accessibility statement (https://bulu.ltd/accessibility/) from Settings / About
- [ ] Check all 5 languages (he, en, ar, fr, ru) incl. RTL screens
- [ ] Remove any demo data / test keys
- [ ] Apple sign-in (required by Apple when Google sign-in exists)
- [ ] Google sign-in: production OAuth client + SHA-1 of release key
- [ ] Supabase: custom SMTP for auth emails (default limit is very low)
- [ ] Supabase: turn "Confirm email" back ON (turned off for development)
- [ ] Replace temporary app icon: it uses Facebook/Instagram/YouTube/TikTok logos — stores reject other brands' logos
- [ ] SMS provider in Supabase (Auth → Phone) + set requirePhoneVerificationForArtists = true
- [ ] Privacy policy: phone number (stored privately, used for verification/contact only), location (not stored)
- [ ] QR / download page: replace APK link with store links (appDownloadUrl in lib/app_state.dart)
