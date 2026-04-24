class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double originalPrice;
  final String description;
  final String imageUrl;
  final List<String> sizes;
  final double rating;
  final int reviews;
  final bool isFeatured;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.description,
    required this.imageUrl,
    required this.sizes,
    this.rating = 4.5,
    this.reviews = 0,
    this.isFeatured = false,
  });

  double get discountPercentage {
    return ((originalPrice - price) / originalPrice * 100).toStringAsFixed(0) as double;
  }
}
