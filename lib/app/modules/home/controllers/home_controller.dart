import 'package:e_commerce_ui/app/data/mock/product_data.dart';
import 'package:e_commerce_ui/app/data/model/category.dart';
import 'package:e_commerce_ui/app/data/model/product.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxInt currentIndexSlider = RxInt(0);
  final List<Category> categories = [
    Category(
      categoryName: "All",
      imageUrl:
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSCw_6wMMihrG1b376AR1kpOVxit6CH38nHJg&s",
    ),
    Category(
      categoryName: "Fashion",
      imageUrl:
      "https://m.media-amazon.com/images/I/814oatSvPpL._AC_SR192,263_.jpg",
    ),
    Category(
      categoryName: "Electronic",
      imageUrl:
      "https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods-max-silver/thumbnail.webp",
    ),
    Category(
      categoryName: "Beauty",
      imageUrl:
      "https://cdn.dummyjson.com/product-images/beauty/red-lipstick/thumbnail.webp",
    ),
    Category(
      categoryName: "Home&Living",
      imageUrl:
      "https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-sofa/thumbnail.webp",
    ),
    Category(
      categoryName: "Groceries",
      imageUrl:
      "https://cdn.dummyjson.com/product-images/groceries/apple/thumbnail.webp",
    ),
    Category(
      categoryName: "Sports",
      imageUrl:
      "https://cdn.dummyjson.com/product-images/sports-accessories/golf-ball/thumbnail.webp",
    ),
    Category(
      categoryName: "Kitchen",
      imageUrl:
      "https://cdn.dummyjson.com/product-images/kitchen-accessories/bamboo-spatula/thumbnail.webp",
    ),
  ];

  RxString seletedCategory = RxString("All");
  RxList<Product> searchedProduct = RxList([]);
  RxString message = RxString("");

  @override
  void onInit() {
    searchedProduct.value = List.from(filterProduct());
    super.onInit();
  }

  List<Product> filterProduct() {
    if (seletedCategory.value == "All") {
      return ProductData.productData;
    }
    return ProductData.productData
        .where(
          (element) => element.category.categoryName == seletedCategory.value,
        )
        .toList();
  }

  void changeSelectedCategory(String category) {
    seletedCategory.value = category;
    searchedProduct.value = List.from(filterProduct());
  }

  void searchProduct(String keyword) {
    if (keyword.isEmpty) {
      searchedProduct.value = List.from(filterProduct());
    } else {
      searchedProduct.value = filterProduct()
          .where(
            (element) => element.productName.toLowerCase().contains(
              keyword.toLowerCase(),
            ),
          )
          .toList();
      if(searchedProduct.isEmpty){
        message.value = "The Product name = $keyword is not found.";
      }
    }
  }
}
