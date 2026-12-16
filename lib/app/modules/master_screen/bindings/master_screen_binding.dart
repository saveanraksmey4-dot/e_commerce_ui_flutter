import 'package:get/get.dart';

import '../controllers/master_screen_controller.dart';

class MasterScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MasterScreenController>(
      () => MasterScreenController(),
    );
  }
}
