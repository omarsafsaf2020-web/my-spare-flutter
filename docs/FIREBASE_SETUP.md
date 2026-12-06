# إعداد Firebase (مرحلة لاحقة)

هذه النسخة لا تتصل بـ Firebase حالياً. لربطها:

1. أنشئ مشروعاً في Firebase Console.
2. ثبّت FlutterFire CLI واتبع إعداد `flutterfire configure`.
3. أضف الحزم المناسبة، مثل `firebase_core` و`firebase_auth` و`cloud_firestore` و`firebase_storage`.
4. هيّئ Firebase في `main()` قبل `runApp`.
5. صمّم نموذج Firestore للإعلانات مع حقول: title, vehicle, category, condition, city, price, sellerId, phone, description, imageUrls, createdAt.
6. ارفع الصور إلى Storage مع حد أقصى 8 صور، وتحقق من نوع الملف وحجمه.
7. فعّل قواعد أمان تمنع المستخدم من تعديل أو حذف إعلان لا يملكه.

لا تنسَ تفعيل App Check ومراجعة قواعد الأمان قبل نشر التطبيق.
