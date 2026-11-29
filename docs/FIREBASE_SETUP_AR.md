# ربط Firebase Auth — خطوات التشغيل

تسجيل الدخول والتحقق واستعادة كلمة المرور وأزرار Google و Apple كلها بقت
متصلة بـ Firebase Auth الحقيقي. المشروع في Firebase اسمه **styliq-c33aa**،
بس لسه مفيش تطبيقات (Android / iOS / Web) مسجّلة فيه، فالتطبيق بيشتغل
وبيقولك إن Firebase مش متظبط لحد ما تنفّذ الخطوات دي مرة واحدة.

## 1) سجّل التطبيقات واعمل ملف الإعدادات

من فولدر المشروع في الترمنال:

```
dart pub global activate flutterfire_cli
flutterfire configure --project=styliq-c33aa
```

اختار المنصات اللي بتشتغل عليها (android و web و ios لو محتاج).
الأمر ده بيكتب `lib/firebase_options.dart` و `android/app/google-services.json`
بالقيم الحقيقية، وبيستبدل الملف المؤقت اللي في الريبو.

## 2) فعّل طرق الدخول في Firebase Console

https://console.firebase.google.com/project/styliq-c33aa/authentication/providers

- **Email/Password**: مفعّل بالفعل.
- **Anonymous**: مفعّل بالفعل (ده اللي بيشغّل "المتابعة كضيف").
- **Google**: فعّله واختار Support email. لو بتشغّل على الويب، ضيف
  `localhost` في Authorized domains.
- **Apple**: فعّله لو هتشتغل على iPhone/iPad/macOS بس (محتاج Apple Developer).

ملاحظة: على الويب (Chrome) تسجيل الدخول بـ Google بيمشي بـ popup من Firebase
نفسه، فمش محتاج تضيف client id في `web/index.html`. على Windows Desktop
(تشغيل `-d windows`) مفيش Google sign-in، والتطبيق بيقولك كده صريح.

## 3) Google على Android: بصمة SHA-1

Google sign-in على أندرويد مش بيشتغل غير لما تضيف بصمة الـ debug key:

```
keytool -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

انسخ سطر **SHA1**، وبعدين من Firebase Console → Project settings → تطبيق
الأندرويد → **Add fingerprint**، وبعدها نزّل `google-services.json` تاني
وحطه مكان القديم.

## 4) شغّل التطبيق

```
flutter pub get
flutter run -d chrome
```

## اللي بيحصل في كل شاشة دلوقتي

| الشاشة | السلوك الحقيقي |
|---|---|
| Login | `signInWithEmailAndPassword`. لو الإيميل لسه مش متحقق، بيوديك لشاشة التحقق. |
| Create Account | بينشئ الحساب، بيحفظ الاسم، وبيبعت إيميل تحقق من Firebase. |
| Email Verification | بيبعت/يعيد إرسال إيميل التحقق، والزرار بيتأكد من السيرفر إن اللينك اتفتح. |
| Forgot Password | `sendPasswordResetEmail` — رابط حقيقي على الإيميل. |
| Guest | `signInAnonymously` — جلسة مجهولة حقيقية. |
| Google | `GoogleAuthProvider` + `signInWithCredential`. |
| Apple | `OAuthProvider('apple.com')` — iOS/macOS بس. |
| Log Out (Settings) | `signOut` من Firebase. |

## ملاحظات

- Firebase بيبعت **لينك تحقق** مش كود ٦ أرقام، فشاشة التحقق اتغيّرت: مفيش
  خانات أرقام، فيه زرار "تحققت - تابع" بيتأكد من حالة الحساب على السيرفر.
- رسائل الأخطاء بقت مترجمة (بريد غلط، كلمة مرور غلط، الحساب موجود، محاولات
  كتير، مفيش نت...).
- لو Firebase مش متظبط، التطبيق بيفتح عادي وبيقولك تنفّذ أمر
  `flutterfire configure` بدل ما يقفل.
- Firestore لسه في test mode وده بيكفّي ٣٠ يوم بس، بعدها لازم Rules حقيقية.
