class Product {
  int id;
  String title;
  String category;
  double price;
  double rating;
  String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
    required this.thumbnail,
  });

  static Product fromMap(Map<String, dynamic> map) {
    return Product(
      id: map["id"],
      title: map["title"],
      category: map["category"] ?? "",
      price: (map["price"] as num).toDouble(),
      rating: (map["rating"] as num).toDouble(),
      thumbnail: map["thumbnail"] ?? "",
    );
  }
}
