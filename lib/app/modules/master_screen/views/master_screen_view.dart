import 'package:e_commerce_ui/app/data/constant/colors.dart';
import 'package:e_commerce_ui/app/modules/cart/controllers/cart_controller.dart';
import 'package:e_commerce_ui/app/modules/master_screen/controllers/master_screen_controller.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:get/get.dart';
import 'package:badges/badges.dart';

class MasterScreenView extends StatelessWidget {
  MasterScreenView({super.key});
  final MasterScreenController _controller = Get.put(MasterScreenController());
  final CartController _cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => _controller.screens[_controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          destinations: [
            NavigationDestination(
              icon: Icon(
                Icons.home,
                color: _controller.currentIndex.value == 0
                    ? kpink1
                    : Colors.grey,
              ),
              label: "Home",
            ),
            NavigationDestination(
              icon: Icon(
                Icons.grid_view,
                color: _controller.currentIndex.value == 1
                    ? kpink1
                    : Colors.grey,
              ),
              label: "Category",
            ),
            NavigationDestination(
              icon: Obx(
                () => Badge(
                  badgeContent: _cartController.products.isEmpty
                      ? null
                      : Text(
                          _cartController.products.length.toString(),
                          style: TextStyle(color: Colors.white),
                        ),
                  badgeStyle: BadgeStyle(
                    badgeColor: _cartController.products.isEmpty
                        ? Colors.transparent
                        : Colors.pinkAccent,
                  ),
                  child: Icon(
                    Icons.shopping_cart,
                    color: _controller.currentIndex.value == 2
                        ? kpink1
                        : Colors.grey,
                  ),
                ),
              ),
              label: "Cart",
            ),
            NavigationDestination(
              icon: Icon(
                Icons.person,
                color: _controller.currentIndex.value == 3
                    ? kpink1
                    : Colors.grey,
              ),
              label: "Profile",
            ),
          ],
          onDestinationSelected: (value) {
            _controller.currentIndex.value = value;
          },
          selectedIndex: _controller.currentIndex.value,
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            if (states.contains(WidgetState.selected)) {
              return TextStyle(color: kpink1, fontWeight: FontWeight.bold);
            }
            return TextStyle(color: Colors.grey, fontWeight: FontWeight.bold);
          }),
        ),
      ),
    );
  }
}
