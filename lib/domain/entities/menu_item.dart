class MenuItem {
  final String id;
  final String name;
  final String category;
  final int price;
  final double rating;
  final String assetPath;
  final String description;
  final bool isFavorite;

  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.assetPath,
    required this.description,
    this.isFavorite = false,
  });

  MenuItem copyWith({
    String? id,
    String? name,
    String? category,
    int? price,
    double? rating,
    String? assetPath,
    String? description,
    bool? isFavorite,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      assetPath: assetPath ?? this.assetPath,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
