class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String thumbnail;
  final List<String> images;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
    required this.images,
  });

  factory ProductModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProductModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      category: json["category"] ?? "",

      price: (json["price"] as num?)?.toDouble() ?? 0,

      discountPercentage:
          (json["discountPercentage"] as num?)
                  ?.toDouble() ??
              0,

      rating:
          (json["rating"] as num?)?.toDouble() ?? 0,

      stock: json["stock"] ?? 0,

      brand: json["brand"] ?? "",

      thumbnail: json["thumbnail"] ?? "",

      images: json["images"] != null
          ? List<String>.from(json["images"])
          : [],
    );
  }


  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "category": category,
      "price": price,
      "discountPercentage": discountPercentage,
      "rating": rating,
      "stock": stock,
      "brand": brand,
      "thumbnail": thumbnail,
      "images": images,
    };
  }


  ProductModel copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    double? price,
    double? discountPercentage,
    double? rating,
    int? stock,
    String? brand,
    String? thumbnail,
    List<String>? images,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description:
          description ?? this.description,
      category:
          category ?? this.category,
      price: price ?? this.price,
      discountPercentage:
          discountPercentage ??
              this.discountPercentage,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      brand: brand ?? this.brand,
      thumbnail:
          thumbnail ?? this.thumbnail,
      images: images ?? this.images,
    );
  }


  double get discountedPrice {
    final discount =
        price * discountPercentage / 100;

    final result = price - discount;

    return result < 0 ? 0 : result;
  }


  bool get inStock => stock > 0;
}