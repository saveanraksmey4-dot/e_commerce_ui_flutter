import 'package:e_commerce_ui/app/data/constant/cart_key.dart';
import 'package:e_commerce_ui/app/data/mock/product_cart_data.dart';
import 'package:e_commerce_ui/app/data/model/product.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class CartController extends GetxController {
  RxList<Product> products = RxList([]);
  //store : int, double, boolean, Map, List
  //retrieve : int, double, boolean, Map, List
  final GetStorage _storage = GetStorage();
  final String _key = cartKey;

  @override
  void onInit() {
    // TODO: implement onInit
    getProductFromStorage();
    super.onInit();
  }

  void getProductFromStorage() {
    final List<dynamic> data = _storage.read(_key) ?? [];
    ProductCartData.data.assignAll(
      data.map((e) => Product.fromMap(Map<String, dynamic>.from(e))).toList(),
    );
    products.value = ProductCartData.data;
    totalPrice();
  }

  Future<void> writeProductToStorage() async {
    await _storage.write(
      _key,
      ProductCartData.data.map((e) => e.toMap()).toList(),
    );
  }

  void addProductToCart(Product product) {
    ProductCartData.data.add(product);
    products.value = List.from(ProductCartData.data);
    totalPrice();
    writeProductToStorage();
  }

  void removeProductFromCart(Product product) {
    ProductCartData.data.remove(product);
    products.value = List.from(ProductCartData.data);
    //When add //key : [{id : 1, name : "A"}, {id : 21, name : "B"}]
    //When delete //key : [{id : 1, name : "A"}]
    writeProductToStorage();
    totalPrice();
  }

  RxNum totalPrices = RxNum(0);
  void increaseQtyProduct(Product product) {
    product.qty.value++;
    totalPrice();
  }

  void decreaseQtyProduct(Product product) {
    if (product.qty.value <= 1) {
      return;
    }
    product.qty.value--;
    totalPrice();
  }

  void totalPrice() {
    totalPrices.value = ProductCartData.data.fold(
      0,
      (previousValue, element) =>
          previousValue +
          (element.discount != null
              ? (element.price - (element.price * (element.discount! / 100))) *
                    element.qty.value
              : element.price * element.qty.value),
    );
  }
}
