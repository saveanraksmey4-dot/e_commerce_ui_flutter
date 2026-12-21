import 'dart:ffi';

import 'package:e_commerce_ui/app/data/constant/theme_mode_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  final GetStorage _storage = GetStorage();
  final String _key = themeModeKey;
  RxBool isDark = RxBool(false);

  @override
  void onInit() {
    // TODO: implement onInit
    isDark.value = _storage.read(_key) ?? false;
    super.onInit();
  }

  ThemeMode get themeMode => isDark.value ? ThemeMode.dark : ThemeMode.light;

  Future<void> changeThemeMode() async {
    // if(isDark.value){
    //   isDark.value = false;
    // }else{
    //   isDark.value = true;
    // }
    isDark.value = !isDark.value;
    Get.changeThemeMode(themeMode);
    await _storage.write(_key, isDark.value);
  }
}
