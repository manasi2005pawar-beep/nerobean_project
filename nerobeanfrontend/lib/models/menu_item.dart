class MenuItemSize {
  final int id;
  final String label;
  final double price;

  MenuItemSize({required this.id, required this.label, required this.price});

  factory MenuItemSize.fromJson(Map<String, dynamic> json) {
    return MenuItemSize(
      id: json['id'] as int,
      label: json['label'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }
}

class MenuItemModel {
  final int id;
  final String name;
  final String category;
  final String? ingredients;
  final String? imageUrl;
  final bool isAvailable;
  final int sortOrder;
  final List<MenuItemSize> sizes;

  MenuItemModel({
    required this.id,
    required this.name,
    required this.category,
    this.ingredients,
    this.imageUrl,
    required this.isAvailable,
    required this.sortOrder,
    required this.sizes,
  });

  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'] as int,
      name: json['name'] as String,
      category: json['category'] as String,
      ingredients: json['ingredients'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isAvailable: json['isAvailable'] as bool,
      sortOrder: json['sortOrder'] as int,
      sizes: (json['sizes'] as List<dynamic>)
          .map((size) => MenuItemSize.fromJson(size as Map<String, dynamic>))
          .toList(),
    );
  }
}
