class ProductModel {
  String nameAr;
  String nameEn;
  String descriptionAr;
  String descriptionEn;
  double price;
  String category;
  bool isAvailable;
  String image;
  String id;

  ProductModel({
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.price,
    required this.category,
    required this.isAvailable,
    required this.image,
    required this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      "itemNameAr": nameAr,
      "itemNameEn": nameEn,
      "descriptionAr": descriptionAr,
      "descriptionEn": descriptionEn,
      "price": price,
      "category": category,
      "isAvailable": isAvailable,
      "imageUrl": image,
      "id": id,
    };
  }

  static ProductModel fromMap(Map<String, dynamic> e) {
    return ProductModel(
      nameAr: e['itemNameAr'] ?? '',
      nameEn: e['itemNameEn'] ?? '',
      descriptionAr: e['descriptionAr'] ?? '',
      descriptionEn: e['descriptionEn'] ?? '',
      price: e['price'] ?? '',
      category: e['category'] ?? '',
      isAvailable: e['isAvailable'] ?? false,
      image: e['imageUrl'] ?? '',
      id: e['id'] ?? '',
    );
  }
}
