class Product {
  final int? id;
  final String name;
  final String description;
  final double price;

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  // Convert a Product object into a Map (for database operations)
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'description': description,
      'price': price,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  // Convert a Map (from DB) into a Product object
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      price: (map['price'] as num).toDouble(),
    );
  }
}
