import 'package:flutter/foundation.dart';
import '../data/sample_listings.dart';
import '../models/listing.dart';

class ListingStore extends ChangeNotifier {
  ListingStore._() : _items = [...sampleListings];
  static final ListingStore instance = ListingStore._();

  final List<Listing> _items;
  final Set<String> _favorites = {};

  List<Listing> get items => List.unmodifiable(_items);
  List<Listing> get favorites => _items.where((e) => _favorites.contains(e.id)).toList();
  bool isFavorite(String id) => _favorites.contains(id);

  void toggleFavorite(String id) {
    if (!_favorites.add(id)) _favorites.remove(id);
    notifyListeners();
  }

  void add(Listing listing) {
    _items.insert(0, listing);
    notifyListeners();
  }
}
