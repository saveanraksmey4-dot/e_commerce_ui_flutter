import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce_ui/app/data/constant/colors.dart';
import 'package:e_commerce_ui/app/data/mock/product_data.dart';
import 'package:e_commerce_ui/app/modules/details_product/views/details_product_view.dart';
import 'package:e_commerce_ui/app/modules/home/controllers/home_controller.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:get/get.dart';
import 'package:badges/badges.dart';

import '../../../data/model/category.dart';
import '../../../data/model/product.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final HomeController _controller = Get.put(HomeController());
  final CarouselSliderController _carouselSliderController =
      CarouselSliderController();
  final List<Map<String, dynamic>> itemSliders = [
    {
      "title": "New Season\nNew You",
      "description": "Discover the latest collection",
      "imageUrl": "assets/images/images1.png",
    },
    {
      "title": "New Season\nNew You",
      "description": "Discover the latest collection",
      "imageUrl": "assets/images/image2.png",
    },
    {
      "title": "New Season\nNew You",
      "description": "Discover the latest collection",
      "imageUrl": "assets/images/image3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "good_morning".tr,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Let's find something special",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.notifications_outlined),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Badge(
                          badgeContent: Text(
                            "3",
                            style: TextStyle(color: Colors.white),
                          ),
                          badgeStyle: BadgeStyle(badgeColor: Colors.pinkAccent),
                          child: Icon(Icons.badge_outlined),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              TextFormField(
                onChanged: (value) {
                  _controller.searchProduct(value);
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                  prefixIcon: Icon(Icons.search),
                  label: Text("Search Product brands"),
                  labelStyle: TextStyle(color: Colors.black),
                  hintText: "Search Product brands.",
                ),
              ),
              SizedBox(height: 10),
              carouselSlider(),
              SizedBox(height: 20),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _controller.categories.length,
                  itemBuilder: (context, index) {
                    final Category category = _controller.categories[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Obx(
                        () => ChoiceChip(
                          label: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Image.network(category.imageUrl!),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                  category.categoryName,
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          selected:
                              _controller.seletedCategory.value ==
                              category.categoryName,
                          onSelected: (value) {
                            // print("Value $value");
                            _controller.changeSelectedCategory(
                              category.categoryName,
                            );
                          },
                          color: WidgetStatePropertyAll(
                            _controller.seletedCategory.value ==
                                    category.categoryName
                                ? Colors.pinkAccent.shade200
                                : Colors.grey.shade300,
                          ),
                          showCheckmark: false,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "feat_pro".tr,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
                  ),
                  TextButton(
                    onPressed: () {},
                    style: ButtonStyle(
                      foregroundColor: WidgetStatePropertyAll(
                        Colors.pinkAccent,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "see_all".tr,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios),
                      ],
                    ),
                  ),
                ],
              ),
              Obx(
                () => _controller.searchedProduct.isEmpty
                    ? Center(
                        child: Text(
                          _controller.message.value,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisExtent: 250,
                          crossAxisCount: 2,
                        ),
                        itemCount: _controller.searchedProduct.length,
                        itemBuilder: (context, index) {
                          final Product product =
                              _controller.searchedProduct[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(
                                () => DetailsProductView(),
                                arguments: {
                                  "product_name": product.productName,
                                  "description": product.description,
                                  "price": product.price,
                                  "rating": product.rating,
                                  "image_url": product.imageUrl,
                                  "discount": product.discount,
                                  "sizes": product.sizes,
                                  "product" : product
                                },
                                transition: Transition.rightToLeftWithFade,
                                duration: Duration(milliseconds: 800),
                                curve: Curves.easeIn
                              );
                            },
                            child: Card(
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 5,
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Hero(
                                        tag: product.id,
                                        child: Image.network(
                                          product.imageUrl[0],
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.productName,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "\$${product.price.toStringAsFixed(2)}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 18,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.star,
                                                color: Colors.orangeAccent,
                                              ),
                                              Text(
                                                product.rating.toString(),
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //carouselSlider
  Widget carouselSlider() => CarouselSlider(
    carouselController: _carouselSliderController,
    items: itemSliders
        .map(
          (e) => Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 5),
                width: Get.width,
                height: 300,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [kpink2, kpink3],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    stops: [0.0, 0.8],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e["title"],
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            e["description"],
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          SizedBox(height: 15),
                          TextButton(
                            onPressed: () {},
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.white,
                              ),
                              foregroundColor: WidgetStatePropertyAll(kpink1),
                            ),
                            child: Text(
                              "Shop Now",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      flex: 3,
                      child: Container(
                        alignment: Alignment.centerRight,
                        child: Image.asset(e["imageUrl"], fit: BoxFit.cover),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(itemSliders.length, (index) {
                    return Obx(
                      () => GestureDetector(
                        onTap: () {
                          // print("index : $index");
                          _carouselSliderController.animateToPage(
                            index,
                            duration: Duration(seconds: 2),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Container(
                          width: 15,
                          height: 5,
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            color: _controller.currentIndexSlider.value == index
                                ? kpink1
                                : Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        )
        .toList(),
    options: CarouselOptions(
      autoPlayAnimationDuration: Duration(seconds: 1),
      autoPlay: true,
      autoPlayCurve: Curves.easeIn,
      viewportFraction: 1,
      onPageChanged: (index, reason) {
        _controller.currentIndexSlider.value = index;
      },
    ),
  );
}
