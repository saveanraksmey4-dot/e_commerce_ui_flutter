import 'package:e_commerce_ui/app/data/mock/product_cart_data.dart';
import 'package:e_commerce_ui/app/data/model/product.dart';
import 'package:get/get.dart';

class CartController extends GetxController {

  @override
  void onInit() {
    // TODO: implement onInit
    totalPrice();
    super.onInit();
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
              ? (element.price - (element.price * (element.discount! / 100))) * element.qty.value
              : element.price * element.qty.value),
    );
  }
}
