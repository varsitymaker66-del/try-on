class GarmentModel {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final String description;
  final List<String> sizes;
  final String color;
  final double price;

  GarmentModel({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.description,
    required this.sizes,
    required this.color,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'imageUrl': imageUrl,
      'description': description,
      'sizes': sizes,
      'color': color,
      'price': price,
    };
  }

  factory GarmentModel.fromMap(Map<String, dynamic> map) {
    return GarmentModel(
      id: map['id'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      imageUrl: map['imageUrl'] as String,
      description: map['description'] as String,
      sizes: List<String>.from(map['sizes'] as List),
      color: map['color'] as String,
      price: (map['price'] as num).toDouble(),
    );
  }
}
