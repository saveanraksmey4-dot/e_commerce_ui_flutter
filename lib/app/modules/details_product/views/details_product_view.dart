import 'package:e_commerce_ui/app/data/constant/colors.dart';
import 'package:e_commerce_ui/app/data/model/product.dart';
import 'package:e_commerce_ui/app/modules/cart/controllers/cart_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/details_product_controller.dart';

class DetailsProductView extends StatelessWidget {
  DetailsProductView({super.key});
  final DetailsProductController _controller = Get.put(
    DetailsProductController(),
  );
  final CartController _cartController = Get.put(CartController());
  @override
  Widget build(BuildContext context) {
    final String productName = Get.arguments["product_name"];
    final String description = Get.arguments["description"];
    final num price = Get.arguments["price"];
    final num? discount = Get.arguments["discount"];
    final num rating = Get.arguments["rating"];
    final List<num>? sizes = Get.arguments["sizes"];
    final List<String> image = Get.arguments["image_url"];
    final Product product = Get.arguments["product"];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite, color: kpink1),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_outline, color: Colors.black),
          ),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Container(
                  width: Get.width,
                  height: 200,
                  // color: Colors.red,
                  child: Hero(
                    tag: product.id,
                    child: Image.network(
                      image[_controller.currentIndexImage.value],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: image.length,
                  itemBuilder: (context, index) {
                    final String itemImage = image[index];
                    return GestureDetector(
                      onTap: () {
                        // print("Index = $index");
                        _controller.currentIndexImage.value = index;
                        // print("Current Index : ${_controller.currentIndexImage.value}");
                      },
                      child: Obx(
                        () => Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(20),
                            border: BoxBorder.all(
                              color:
                                  _controller.currentIndexImage.value == index
                                  ? Colors.pinkAccent
                                  : Colors.transparent,
                              width:
                                  _controller.currentIndexImage.value == index
                                  ? 5
                                  : 0,
                            ),
                          ),
                          child: Image.network(itemImage),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Text(
                productName,
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 28),
              ),
              SizedBox(height: 5),
              Text(
                description,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.orangeAccent),
                  SizedBox(width: 5),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      text: rating.toStringAsFixed(2),
                      children: [
                        TextSpan(
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.normal,
                          ),
                          text: " (1.2k reviews)",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    discount != null
                        ? "\$${(price - (price * (discount / 100))).toStringAsFixed(2)}"
                        : "\$${price.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: kpink1,
                    ),
                  ),
                  discount != null
                      ? Text(
                          "\$${price.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        )
                      : SizedBox(),
                  discount != null
                      ? Container(
                          decoration: BoxDecoration(
                            color: kpink1,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 5,
                          ),
                          child: Text(
                            "$discount %OFF",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        )
                      : SizedBox(),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "Select Size",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              sizes != null
                  ? SizedBox(
                      height: 65,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: sizes.length,
                        itemBuilder: (context, index) {
                          final num size = sizes[index];
                          return GestureDetector(
                            onTap: () {
                              _controller.currentIndexSize.value = index;
                            },
                            child: Obx(
                              () => Container(
                                alignment: Alignment.center,
                                height: 65,
                                width: 65,
                                margin: EdgeInsets.symmetric(horizontal: 10),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 20,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      _controller.currentIndexSize.value ==
                                          index
                                      ? kpink1
                                      : Colors.grey[300],
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  size.toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color:
                                        _controller.currentIndexSize.value ==
                                            index
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  : SizedBox(),
              SizedBox(height: 20),

              Obx(
                () => Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color:
                        _cartController.products.any(
                          (element) => element.id == product.id,
                        )
                        ? Colors.grey
                        : null,
                    borderRadius: BorderRadius.circular(20),
                    gradient:
                        _cartController.products.any(
                          (element) => element.id == product.id,
                        )
                        ? null
                        : LinearGradient(colors: [kpink1, kpink2]),
                  ),
                  child: TextButton(
                    onPressed:
                        _cartController.products.any(
                          (element) => element.id == product.id,
                        )
                        ? null
                        : () {
                            _cartController.addProductToCart(product);
                          },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.white,
                          size: 25,
                        ),
                        SizedBox(width: 20),
                        Text(
                          "Add to Cart",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.car_crash_rounded),
                        SizedBox(width: 20),
                        Column(
                          children: [
                            Text("Free Shipping"),
                            Text("Orders Over \$50"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.car_crash_rounded),
                        SizedBox(width: 20),
                        Column(
                          children: [
                            Text("Free Shipping"),
                            Text("Orders Over \$50"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
