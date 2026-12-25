import 'package:e_commerce_ui/app/data/model/product.dart';

class Category {
  final String categoryName;
  final String? imageUrl;
  Category({required this.categoryName, this.imageUrl});

  factory Category.fromMap(Map<String, dynamic> map) =>
      Category(categoryName: map["categoryName"], imageUrl:  map["imageUrl"]);

  Map<String, dynamic> toMap() => {
    "categoryName" : categoryName,
    "imageUrl" : imageUrl
  };
}
