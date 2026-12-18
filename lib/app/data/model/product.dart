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
    int qty = 1
  }) : qty = qty.obs;
}
