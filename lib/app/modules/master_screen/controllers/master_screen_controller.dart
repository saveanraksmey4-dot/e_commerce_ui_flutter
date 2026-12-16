import 'package:get/get.dart';

import '../../cart/views/cart_view.dart';
import '../../category/views/category_view.dart';
import '../../home/views/home_view.dart';
import '../../profile/views/profile_view.dart';
import 'package:flutter/material.dart';

class MasterScreenController extends GetxController {
  final List<Widget> screens = [
    HomeView(),
    CategoryView(),
    CartView(),
    ProfileView()
  ];
  RxInt currentIndex = RxInt(0);
}