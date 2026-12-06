import 'package:flutter/material.dart';
import '../services/listing_store.dart';
import '../widgets/listing_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final search = TextEditingController();
  String category = 'الكل';
  final categories = ['الكل', 'محركات', 'هيكل وبدن', 'كهرباء وإنارة', 'نواقل الحركة', 'تبريد'];
  @override
  void dispose() { search.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: ListingStore.instance, builder: (context, _) {
      final query = search.text.trim().toLowerCase();
      final items = ListingStore.instance.items.where((e) {
        final matches = '${e.title} ${e.vehicle} ${e.city} ${e.category}'.toLowerCase().contains(query);
        return matches && (category == 'الكل' || e.category == category);
      }).toList();
      return CustomScrollView(slivers: [
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(18, 18, 18, 8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFF146B50), borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.build_circle_outlined, color: Colors.white, size: 29)),
            const SizedBox(width: 10),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('My Spare', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              Text('ماي سبير | سوق قطع الغيار', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ])),
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          ]),
          const SizedBox(height: 20),
          Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF146B50), Color(0xFF23936D)]),
            borderRadius: BorderRadius.circular(20)),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('قطعتك اللي تدور عليها تلقاها هنا', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(height: 5), Text('بيع وشراء قطع غيار السيارات في ليبيا', style: TextStyle(color: Colors.white70)),
            ])),
          const SizedBox(height: 15),
          TextField(controller: search, onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(hintText: 'ابحث عن قطعة أو سيارة أو مدينة', prefixIcon: Icon(Icons.search))),
          const SizedBox(height: 14),
          const Text('الأقسام', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 9),
          SizedBox(height: 42, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) => ChoiceChip(label: Text(categories[i]), selected: category == categories[i],
              onSelected: (_) => setState(() => category = categories[i])))),
          const SizedBox(height: 12),
          Row(children: [const Text('أحدث الإعلانات', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const Spacer(), Text('${items.length} إعلان', style: const TextStyle(color: Colors.grey, fontSize: 12))]),
        ]))),
        if (items.isEmpty) const SliverFillRemaining(child: Center(child: Text('ما لقينا إعلانات مطابقة للبحث'))),
        SliverPadding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 20), sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate((_, i) => ListingCard(listing: items[i]), childCount: items.length),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .70))),
      ]);
    });
  }
}
