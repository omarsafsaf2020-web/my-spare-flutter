import 'package:flutter/material.dart';
import '../services/listing_store.dart';
import '../widgets/listing_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: ListingStore.instance, builder: (_, __) {
    final items = ListingStore.instance.favorites;
    return Scaffold(appBar: AppBar(title: const Text('المفضلة')), body: items.isEmpty
      ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.favorite_border, size: 54, color: Colors.grey), SizedBox(height: 10), Text('ما عندكش عناصر في المفضلة')]))
      : GridView.builder(padding: const EdgeInsets.all(16), itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .70),
        itemBuilder: (_, i) => ListingCard(listing: items[i])));
  });
}
