import 'package:flutter/material.dart';
import '../models/listing.dart';
import '../services/listing_store.dart';
import '../screens/listing_details_screen.dart';

class ListingCard extends StatelessWidget {
  final Listing listing;
  const ListingCard({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ListingDetailsScreen(listing: listing))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Container(height: 112, color: const Color(0xFFEAF1ED), alignment: Alignment.center,
            child: Text(listing.emoji, style: const TextStyle(fontSize: 52))),
          Padding(padding: const EdgeInsets.all(11), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(listing.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))),
              AnimatedBuilder(animation: ListingStore.instance, builder: (_, __) => IconButton(
                visualDensity: VisualDensity.compact, padding: EdgeInsets.zero,
                onPressed: () => ListingStore.instance.toggleFavorite(listing.id),
                icon: Icon(ListingStore.instance.isFavorite(listing.id) ? Icons.favorite : Icons.favorite_border,
                  color: ListingStore.instance.isFavorite(listing.id) ? Colors.red : Colors.grey),
              )),
            ]),
            Text(listing.vehicle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            const SizedBox(height: 8),
            Text('${listing.price} د.ل', style: const TextStyle(color: Color(0xFF146B50), fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 5),
            Row(children: [const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey), Text(listing.city, style: const TextStyle(fontSize: 12, color: Colors.grey))]),
          ])),
        ]),
      ),
    );
  }
}
