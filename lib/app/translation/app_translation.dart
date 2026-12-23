import 'package:e_commerce_ui/app/translation/languages/en_us.dart';
import 'package:e_commerce_ui/app/translation/languages/km_kh.dart';
import 'package:get/get.dart';

class AppTranslation extends Translations{
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    "km_KH" : KmKh.km_KH,
    "en_US" : EnUs.en_US
  };
}