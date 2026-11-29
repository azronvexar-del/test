# StyliQ — دليل التشغيل على Windows

## المتطلبات
1. Windows 10 أو أحدث.
2. Flutter SDK (نسخة stable حديثة، 3.x). حمّله من:
   https://docs.flutter.dev/get-started/install/windows
   وفك ضغطه مثلًا في `C:\flutter` وضيف `C:\flutter\bin` على متغير PATH.
3. للتشغيل على Windows Desktop: ثبّت Visual Studio 2022 مع حزمة
   "Desktop development with C++".
4. للتشغيل على Chrome: يكفي Google Chrome فقط.

## خطوات التشغيل
1. فك ضغط ملف المشروع ZIP في أي مكان، مثل `C:\styliq`.
2. افتح PowerShell أو CMD جوه فولدر المشروع.
3. نفّذ الأوامر دي بالترتيب:
   ```
   flutter doctor
   flutter pub get
   flutter run -d windows
   ```
   أو لو عايز تشغّله في المتصفح:
   ```
   flutter run -d chrome
   ```
4. أول تشغيل بياخد وقت أطول عشان بيحمّل الحزم ويبني المشروع.

## ملاحظات مهمة
- التطبيق UI كامل، وبيانات الخزانة والإطلالات لسه وهمية (mock data).
  اللي متوصل بخدمة حقيقية دلوقتي: **تسجيل الدخول والتحقق واستعادة كلمة
  المرور وأزرار Google و Apple ووضع الضيف** — كلها Firebase Auth حقيقي
  (مشروع styliq-c33aa). خطوات التفعيل في `docs/FIREBASE_SETUP_AR.md`.
  وكمان شاشات الحساب والإعدادات والترحيب في الرئيسية بتعرض اسم وإيميل وصورة
  حساب Firebase الحقيقي (والضيف بيتكتب "ضيف").
  لسه: FastAPI / Firestore لبيانات الخزانة والإطلالات، والذكاء الاصطناعي الحقيقي.
- كل أماكن التكامل الحقيقية معزولة في طبقات واضحة (repository interfaces
  + mock implementations) عشان الفريق يبدلها بالخدمات الحقيقية بعدين.
- الصور المستخدمة صور بديلة مؤقتة من Unsplash لحد ما صور التصميم الأصلية
  تتصدّر من Figma.
- الخطوط موجودة في `assets/fonts/` والصور في `assets/images/`.
- قائمة الشاشات الـ 33 وحالة كل واحدة في `docs/CHECKLIST.md`.

## حاجات شغالة كـ Demo فقط (مش متوصلة بخدمات حقيقية)
- تسجيل الدخول وإنشاء الحساب والتحقق واستعادة كلمة المرور: حقيقي عبر
  Firebase Auth (مش mock). محتاج تنفّذ `flutterfire configure` مرة واحدة
  الأول (شوف `docs/FIREBASE_SETUP_AR.md`).
- تطبيق الثيمات: الاختيار والـ Apply بيحصل في حالة وهمية داخل شاشة الثيمات؛ إعادة تلوين التطبيق كله مش مربوطة. معاينة Live Canvas متنفذة لثيم Cute Pink بس (زي التصميم)، وباقي الثيمات بتظهر رسالة توضيحية.
- كل أزرار الذكاء الاصطناعي (Analyze, Stylist Bot, توصيات): نصائح وبيانات ثابتة، مفيش نموذج حقيقي.
- أزرار مش مربوطة عن قصد (بتظهر رسالة "Demo only"): Password & Security, Privacy Settings, Outfit Calendar, Recently Viewed, Help Center, Contact Concierge, About, Terms & Privacy, حذف الحساب.
- Continue with Google: متوصل بـ Firebase، ومحتاج تفعيل Google + بصمة SHA-1
  في Firebase Console. Continue with Apple: متوصل بالكود، وبيشتغل على
  iPhone/iPad/macOS بس.
- الطقس والموقع: بيانات باريس الثابتة من التصميم، مش تتبع حي.

## ملاحظة عن الاختبارات
- 31 اختبار golden بيثبت إن كل شاشة بتترندر صح (390x844).
- 11 اختبار flows في test/flows_test.dart بيثبت التنقل بين الشاشات والتحكم في الحالة الوهمية (bottom nav, styling flow, themes, filters, settings, login).
- دي مش تغطية وظيفية شاملة؛ التكامل الحقيقي مسؤولية الفريق.
