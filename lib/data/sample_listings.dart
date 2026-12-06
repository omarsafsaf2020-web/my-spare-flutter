import '../models/listing.dart';

final sampleListings = <Listing>[
  Listing(id: '1', title: 'محرك تويوتا هايلوكس 2.7', vehicle: 'تويوتا هايلوكس', category: 'محركات', condition: 'مستعمل ممتاز', city: 'أجدابيا', price: '4,500', seller: 'محمود لقطع الغيار', phone: '0910000001', description: 'محرك بحالة ممتازة، مفحوص وجاهز للتركيب. التواصل للجادين.', emoji: '⚙️', createdAt: DateTime.now()),
  Listing(id: '2', title: 'باب أمامي يمين كامري', vehicle: 'تويوتا كامري', category: 'هيكل وبدن', condition: 'مستعمل', city: 'بنغازي', price: '650', seller: 'سوق التشليح', phone: '0920000002', description: 'باب أصلي بحالة جيدة مع الزجاج، توجد صور إضافية عند التواصل.', emoji: '🚘', createdAt: DateTime.now()),
  Listing(id: '3', title: 'طقم فوانيس أمامية', vehicle: 'هيونداي إلنترا', category: 'كهرباء وإنارة', condition: 'جديد', city: 'طرابلس', price: '380', seller: 'عالم السيارات', phone: '0930000003', description: 'طقم فوانيس جديد، السعر للطقم كامل.', emoji: '💡', createdAt: DateTime.now()),
  Listing(id: '4', title: 'قير أوتوماتيك', vehicle: 'ميتسوبيشي L200', category: 'نواقل الحركة', condition: 'مستعمل ممتاز', city: 'مصراتة', price: '2,200', seller: 'الوكيل لقطع الغيار', phone: '0940000004', description: 'قير مجرّب ويعمل بصورة ممتازة.', emoji: '🔩', createdAt: DateTime.now()),
  Listing(id: '5', title: 'رديتر تبريد', vehicle: 'نيسان باترول', category: 'تبريد', condition: 'جديد', city: 'سبها', price: '520', seller: 'قطع غيار الجنوب', phone: '0950000005', description: 'رديتر جديد مناسب لعدة موديلات، تأكد من رقم القطعة قبل الشراء.', emoji: '🧰', createdAt: DateTime.now()),
];
