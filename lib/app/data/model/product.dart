import 'package:e_commerce_ui/app/data/model/category.dart';
import 'package:get/get.dart';

class Product {
  final int id;
  final String productName;
  final String description;
  final num price;
  final num rating;
  final List<String> imageUrl;
  final num? discount;
  final List<num>? sizes;
  final Category category;
  RxInt qty;

  Product({
    required this.id,
    required this.productName,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    this.discount,
    this.sizes,
    required this.category,
    int qty = 1,
  }) : qty = qty.obs;

  // List<dynamic>
  //constructor for retrieve data
  factory Product.fromMap(Map<String, dynamic> map) => Product(
    id: map["id"],
    productName: map["productName"],
    description: map["description"],
    price: map["price"],
    rating: map["rating"],
    imageUrl: List<String>.from(map["imageUrl"]),
    category: Category.fromMap(Map<String, dynamic>.from(map["category"])),
    qty: map["qty"],
    discount: map["discount"],
    sizes: map["sizes"] != null ? List<num>.from(map["sizes"]) : null,
  );

  //method for store data
  Map<String, dynamic> toMap() => {
    "id": id,
    "productName": productName,
    "description": description,
    "price": price,
    "rating": rating,
    "imageUrl": imageUrl,
    "category": category.toMap(),
    "qty": qty.value,
    "discount": discount,
    "sizes": sizes,
  };
}
