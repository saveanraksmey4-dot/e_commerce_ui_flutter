import 'dart:ui';

import 'package:e_commerce_ui/app/data/constant/translate_key.dart';
import 'package:e_commerce_ui/app/translation/language/code/language_code.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TranslateController extends GetxController {
  final GetStorage _storage = GetStorage();
  final String _key = translateKey;
  RxString languageCode = RxString("");

  @override
  void onInit() {
    // TODO: implement onInit
    languageCode.value = _storage.read(_key) ?? LanguageCode.en.name;
    super.onInit();
  }

  Locale getCurrentLanguage() {
    return languageCode.value == LanguageCode.en.name
        ? Locale("en", "US")
        : Locale("km", "KH");
  }

  Future<void> changeLanguage(String changeLanguageCode) async {
    languageCode.value = changeLanguageCode;
    Get.updateLocale(
      languageCode.value == LanguageCode.en.name
          ? Locale("en", "US")
          : Locale("km", "KH"),
    );
    await _storage.write(_key, languageCode.value);
  }
}
