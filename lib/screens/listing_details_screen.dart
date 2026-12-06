import 'package:flutter/material.dart';
import '../models/listing.dart';
import '../services/listing_store.dart';

class ListingDetailsScreen extends StatelessWidget {
  final Listing listing;
  const ListingDetailsScreen({super.key, required this.listing});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('تفاصيل الإعلان')), body: ListView(padding: const EdgeInsets.all(18), children: [
      Container(height: 210, decoration: BoxDecoration(color: const Color(0xFFEAF1ED), borderRadius: BorderRadius.circular(20)),
        child: Center(child: Text(listing.emoji, style: const TextStyle(fontSize: 90)))),
      const SizedBox(height: 18),
      Text(listing.title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      Text('${listing.price} د.ل', style: const TextStyle(fontSize: 22, color: Color(0xFF146B50), fontWeight: FontWeight.w900)),
      const Divider(height: 28),
      _info('السيارة', listing.vehicle), _info('القسم', listing.category), _info('الحالة', listing.condition), _info('المدينة', listing.city),
      const SizedBox(height: 16), const Text('الوصف', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      const SizedBox(height: 6), Text(listing.description),
      const SizedBox(height: 18), const Text('بيانات البائع', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      _info('اسم البائع', listing.seller), _info('رقم التواصل', listing.phone),
      const SizedBox(height: 20),
      AnimatedBuilder(animation: ListingStore.instance, builder: (_, __) => OutlinedButton.icon(
        onPressed: () => ListingStore.instance.toggleFavorite(listing.id),
        icon: Icon(ListingStore.instance.isFavorite(listing.id) ? Icons.favorite : Icons.favorite_border),
        label: Text(ListingStore.instance.isFavorite(listing.id) ? 'إزالة من المفضلة' : 'أضف للمفضلة'))),
      const SizedBox(height: 8),
      FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ميزة الاتصال ستُفعّل بعد ربط خدمة التواصل.'))),
        icon: const Icon(Icons.phone), label: const Text('تواصل مع البائع')),
    ]));
  }
  Widget _info(String title, String value) => Padding(padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(children: [SizedBox(width: 105, child: Text(title, style: const TextStyle(color: Colors.grey))), Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)))]));
}
