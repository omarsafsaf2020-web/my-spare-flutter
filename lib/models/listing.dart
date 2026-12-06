class Listing {
  final String id;
  final String title;
  final String vehicle;
  final String category;
  final String condition;
  final String city;
  final String price;
  final String seller;
  final String phone;
  final String description;
  final String emoji;
  final DateTime createdAt;

  const Listing({
    required this.id,
    required this.title,
    required this.vehicle,
    required this.category,
    required this.condition,
    required this.city,
    required this.price,
    required this.seller,
    required this.phone,
    required this.description,
    required this.emoji,
    required this.createdAt,
  });
}
