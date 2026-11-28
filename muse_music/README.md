# Muse Music

تطبيق Flutter لأندرويد للاستماع إلى الملفات الصوتية المحلية والبحث عن الأغاني عبر كتالوج YouTube.

## المميزات الحالية
- إضافة ملفات صوتية من الهاتف.
- مشغل مصغر ومشغل كامل مع شريط تقدم.
- تشغيل، إيقاف، التالي، السابق، shuffle، والتكرار.
- حفظ المكتبة والمفضلة ومفتاح API على الجهاز.
- بحث محلي وبحث كتالوج YouTube مع عرض النتائج وفتحها في تطبيق YouTube.
- بناء APK تلقائيًا من GitHub Actions.

> البحث عبر YouTube يعرض نتائج الكتالوج فقط ويفتحها على YouTube؛ لا يقوم بتنزيل أو استخراج بث صوتي.

## تشغيل المشروع
1. تثبيت Flutter و Android Studio.
2. فتح مجلد `muse_music`.
3. تشغيل `flutter pub get`.
4. تشغيل `flutter test` و `flutter analyze`.
5. توصيل جهاز Android أو تشغيل محاكي.
6. `flutter run`.

لإنشاء APK: `flutter build apk --release`.

## البحث عبر YouTube
1. إنشاء مشروع في Google Cloud Console.
2. تفعيل YouTube Data API v3.
3. إنشاء API Key.
4. إدخال المفتاح داخل شاشة البحث في التطبيق وحفظه.

يُنصح بتقييد المفتاح على API YouTube Data API v3 وعلى التطبيقات/البيئات المناسبة. المفتاح محفوظ محليًا في إعدادات التطبيق، لكنه ليس مخزنًا آمنًا للأسرار.

## الحصول على APK
افتح تبويب Actions في المستودع، اختر آخر تشغيل ناجح لـ Build Muse Music APK، ثم نزّل artifact باسم `muse-music-release-apk`.

