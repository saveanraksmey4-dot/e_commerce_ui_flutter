import 'package:e_commerce_ui/app/modules/profile/controllers/profile_controller.dart';
import 'package:e_commerce_ui/app/translation/app_translation.dart';
import 'package:e_commerce_ui/app/translation/controller/translate_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/routes/app_pages.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final ProfileController profileController = Get.put(ProfileController());
  final TranslateController translateController = Get.put(TranslateController());
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(useMaterial3: true),
      darkTheme: ThemeData.dark(),
      themeMode: profileController.themeMode,
      translations: AppTranslation(),
      locale: translateController.getCurrentLanguage(),
      fallbackLocale: Locale("en", "US"),
  ),
  );
}
