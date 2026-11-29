# StyliQ 33-screen implementation checklist

Source of truth for scope. Statuses: coded = Dart screen written and analyzing clean;
golden = golden test renders at 390x844 and passes; visual = rendered output compared
against Figma capture/crops at 100%; interactions = taps, validation, and mock flows
exercised (not just rendered).

Caveat: an all-yes table is not comprehensive functional validation. Goldens prove
first-frame rendering at 390x844; the 11 flow tests in test/flows_test.dart prove the
wired routes and mock state changes (bottom nav, styling flow, theme apply, filters,
settings rows, retry, login). Intentional demo-only controls are listed in
docs/RUN_GUIDE_AR.md.

| # | Screen | Figma node | coded | golden | visual | interactions | notes |
|---|--------|-----------|-------|--------|--------|--------------|-------|
| 1 | Splash | 30-2 | yes | yes | yes | partial | auto-advance timer |
| 2 | Onboarding-DigitalWardrobe | 30-295 | yes | yes | yes | partial | PageView step 1 of 3 |
| 3 | Onboarding-OutfitInspiration | 30-94 | yes | yes | yes | partial | PageView step 2 of 3 |
| 4 | Onboarding-AIStylist | 2-5181 | yes | yes | yes | partial | PageView step 3 of 3 |
| 5 | Welcome | 30-219 | yes | yes | yes | partial | hero uses replacement Unsplash photo |
| 6 | AuthenticationWelcome | 30-923 | yes | yes | yes | partial | scrolls; bottom terms reachable |
| 7 | CreateAccount | 30-393 | yes | yes | yes | partial | strength meter + validation; creates a real Firebase account and sends the verification email |
| 8 | Login | 30-829 | yes | yes | yes | partial | Firebase Auth email/password + Google/Apple, validation |
| 9 | GuestMode | 30-714 | yes | yes | yes | partial | signs in anonymously with Firebase; AI row labeled Demo |
| 10 | EmailVerification | 30-610 | yes | yes | yes | partial | verification-link flow (Firebase sends a link, not a code); resend + server check |
| 11 | ForgotPassword | 30-520 | yes | yes | yes | partial | real Firebase password-reset email |
| 12 | Home | 30-1023 | yes | yes | yes | partial | greeting uses the signed-in account name; recaptured at 100% in 5 sections (docs/figma_reference/home_sections/); replacement hero/curated photos |
| 13 | NetworkError | 5-9929 | yes | yes | yes | partial | offline cache card with 3 archived photos; reconnect button; header on two rows for full title |
| 14 | WardrobeFilter | 5-9632 | yes | yes | yes | partial | long frame; filter groups + palette grid; 4th active chip label Charcoal inferred from cut capture |
| 15 | CameraPermission | 5-9511 | yes | yes | yes | partial | permission explanation rows; Allow/Not-Now buttons |
| 16 | EmptyFavorites | 5-10031 | yes | yes | yes | partial | empty saved state with CTA; bottom nav active Saved |
| 17 | MainSettings | 5-9209 | yes | yes | yes | partial | identity card + QR + 3 grouped sections; rows wired to sub-screens where they exist |
| 18 | ThemeGallery | 5-8719 | yes | yes | yes | partial | long frame 2754px; current-theme card + 5 theme cards with inspect |
| 19 | ThemePreview | 5-8556 | yes | yes | yes | partial | Cute Pink live preview home mock + palette breakdown hex list + apply/cancel |
| 20 | OutfitPreferences | 5-8348 | yes | yes | yes | partial | step 2 of 4; archetype chips, palette swatches, formality + climate selects in mock state |
| 21 | ChooseOccasion | 5-8127 | yes | yes | yes | partial | step 1 of 4; 6 occasion cards; last 2 card titles/tags partially legible in capture, approximated |
| 22 | Weather | 5-7937 | yes | yes | yes | partial | step 3 of 4; telemetry card, layering matrix, curation requirements; stylist note body text written to match tone |
| 23 | AIStylistMain | 5-7650 | yes | yes | yes | partial | long frame 390x2166.75; presets 4 and 5 names inferred (only 3 captured); demo labels kept |
| 24 | AIClothingAnalysis | 2-7452 | yes | yes | yes | partial | 100% refs in wardrobe_sections/; property values matched to white-tee photo; demo-simulation label; Cancel pops route; Analyze button in AddNewClothing navigates here |
| 25 | MyWardrobeMain | 2-7196 | yes | yes | yes | partial | recaptured at 100% (wardrobe_sections/); replacement product photos |
| 26 | AddNewClothing | 2-7058 | yes | yes | yes | partial | 100% refs in clothing_details_sections + wardrobe_sections; draft photo matched to white-tee copy; AI button shows demo snackbar |
| 27 | ClothingDetails | 2-6890 | yes | yes | yes | partial | recaptured at 100% (clothing_details_sections/); hero photo is olive jacket replacement, copy matched to it |
| 28 | OuterwearCategory | 2-6658 | yes | yes | yes | partial | recaptured at 100% (clothing_details_sections/); card copy matched to olive jacket + navy blazer photos |
| 29 | Notifications | 2-6500 | yes | yes | yes | partial | recaptured at 100% (notifications_sections/); 4 cards + settings row; look preview copy matched to olive jacket photo |
| 30 | Profile | 2-6240 | yes | yes | yes | partial | name/email/photo from Firebase Auth (guest session labeled); recaptured at 100% (profile_sections/); identity card, stats, Style DNA, preferences rows |
| 31 | EditProfile | 2-6114 | yes | yes | yes | partial | name saves to Firebase, email read-only; recaptured at 100% (editprofile_sections/); form fields, bias segmented, location sync, save/cancel pop |
| 32 | MyStyleProfile | 2-5555 | yes | yes | yes | partial | recaptured at 100% (mystyle_sections/); moodboard is 2x2 collage of wardrobe assets |
| 33 | LanguageSelection | 2-4322 | yes | yes | yes | partial | recaptured at 100% (language_sections/); cards wired to LocaleCubit toggle; Arabic preview renders RTL with Cairo fallback |

Counting rule: one Figma frame = one screen; the three onboarding frames are three
screens. Placeholder Home does not count as implemented.
