import 'package:flutter/material.dart';
import '../models/listing.dart';
import '../services/listing_store.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({super.key});
  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}
class _AddListingScreenState extends State<AddListingScreen> {
  final form = GlobalKey<FormState>();
  final title = TextEditingController(), vehicle = TextEditingController(), price = TextEditingController(),
    city = TextEditingController(text: 'أجدابيا'), seller = TextEditingController(), phone = TextEditingController(),
    description = TextEditingController();
  String category = 'محركات', condition = 'مستعمل ممتاز';
  final categories = ['محركات', 'هيكل وبدن', 'كهرباء وإنارة', 'نواقل الحركة', 'تبريد', 'إطارات وعجلات', 'أخرى'];
  final conditions = ['جديد', 'مستعمل ممتاز', 'مستعمل', 'يحتاج صيانة'];
  @override
  void dispose() { for (final c in [title, vehicle, price, city, seller, phone, description]) { c.dispose(); } super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('أضف إعلان جديد')),
    body: Form(key: form, child: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('بيانات القطعة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      _field(title, 'اسم القطعة', required: true), _field(vehicle, 'نوع السيارة والموديل', required: true),
      _dropdown('القسم', category, categories, (v) => setState(() => category = v)),
      _dropdown('حالة القطعة', condition, conditions, (v) => setState(() => condition = v)),
      _field(price, 'السعر بالدينار الليبي', required: true, number: true),
      _field(city, 'المدينة', required: true),
      const SizedBox(height: 12), const Text('بيانات البائع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      _field(seller, 'اسم البائع', required: true), _field(phone, 'رقم الهاتف', required: true, number: true),
      _field(description, 'وصف القطعة', lines: 4),
      const SizedBox(height: 10),
      Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: const Color(0xFFEAF1ED), borderRadius: BorderRadius.circular(12)),
        child: const Text('ملاحظة: إضافة الصور وتخزين الإعلانات على الإنترنت ستُفعّل في مرحلة ربط Firebase.')),
      const SizedBox(height: 18),
      FilledButton(onPressed: _submit, child: const Padding(padding: EdgeInsets.all(12), child: Text('نشر الإعلان'))),
    ])));
  Widget _field(TextEditingController c, String label, {bool required = false, bool number = false, int lines = 1}) =>
    Padding(padding: const EdgeInsets.only(bottom: 12), child: TextFormField(controller: c, maxLines: lines,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(labelText: label),
      validator: (v) => required && (v == null || v.trim().isEmpty) ? 'الحقل مطلوب' : null));
  Widget _dropdown(String label, String value, List<String> options, ValueChanged<String> onChanged) =>
    Padding(padding: const EdgeInsets.only(bottom: 12), child: DropdownButtonFormField<String>(value: value, decoration: InputDecoration(labelText: label),
      items: options.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(), onChanged: (v) { if (v != null) onChanged(v); }));
  void _submit() {
    if (!form.currentState!.validate()) return;
    final item = Listing(id: DateTime.now().microsecondsSinceEpoch.toString(), title: title.text.trim(),
      vehicle: vehicle.text.trim(), category: category, condition: condition, city: city.text.trim(),
      price: price.text.trim(), seller: seller.text.trim(), phone: phone.text.trim(),
      description: description.text.trim().isEmpty ? 'لا يوجد وصف إضافي.' : description.text.trim(),
      emoji: '🔧', createdAt: DateTime.now());
    ListingStore.instance.add(item);
    for (final c in [title, vehicle, price, seller, phone, description]) { c.clear(); }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تمت إضافة الإعلان محلياً بنجاح')));
  }
}
