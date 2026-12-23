import 'package:e_commerce_ui/app/modules/profile/controllers/profile_controller.dart';
import 'package:e_commerce_ui/app/translation/controller/translate_controller.dart';
import 'package:e_commerce_ui/app/translation/language/code/language_code.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});
  final ProfileController _controller = Get.find<ProfileController>();
  final TranslateController _translateController =
      Get.find<TranslateController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                        "https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQFCepT5W6KFP8QSQZZuWRFKrZHjG0mA4KqMRFZ3NdURSurza0B",
                      ),
                      radius: 50,
                    ),
                    SizedBox(width: 30),
                    Column(
                      children: [
                        Column(
                          children: [
                            Text(
                              "Sarah Johnson",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                            Text(
                              'sarah@gmail.com',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        TextButton(
                          onPressed: () {},
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              Colors.pink[100],
                            ),
                            foregroundColor: WidgetStatePropertyAll(
                              Colors.pink,
                            ),
                            padding: WidgetStatePropertyAll(
                              EdgeInsets.symmetric(
                                horizontal: 25,
                                vertical: 15,
                              ),
                            ),
                          ),
                          child: Text(
                            "Edit Profile",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                listTileButton(
                  icon: Icon(Icons.badge),
                  title: "My Orders",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.favorite_border),
                  title: "Wishlist",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.location_on),
                  title: "Addresses",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.payment),
                  title: "Payment Methods",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.notifications),
                  title: "Notifications",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.help_outline),
                  title: "Help & Support",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.settings),
                  title: "Settings",
                  trailingIcon: Icon(Icons.arrow_forward_ios),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.translate),
                  title: "Translation",
                  onTap: () {
                    Get.dialog(
                      AlertDialog(
                        content: Obx(
                          () => Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color:
                                  _translateController.languageCode.value ==
                                      LanguageCode.km.name
                                      ? Colors.blue.shade900
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20)
                                ),
                                width: Get.width,
                                child: TextButton(
                                  onPressed: () {
                                    _translateController.changeLanguage(
                                      LanguageCode.km.name,
                                    );
                                    Get.back();
                                  },
                                  child: Text("Khmer", style: TextStyle(
                                      color: _translateController.languageCode.value ==
                                          LanguageCode.km.name ? Colors.white : Colors.black
                                  ),),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color:
                                      _translateController.languageCode.value ==
                                          LanguageCode.en.name
                                      ? Colors.blue.shade900
                                      : Colors.transparent,
                                    borderRadius: BorderRadius.circular(20)
                                ),
                                width: Get.width,
                                child: TextButton(
                                  onPressed: () {
                                    _translateController.changeLanguage(
                                      LanguageCode.en.name,
                                    );
                                    Get.back();
                                  },
                                  child: Text("English", style: TextStyle(
                                      color: _translateController.languageCode.value ==
                                          LanguageCode.en.name ? Colors.white : Colors.black
                                  ),),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                SizedBox(height: 5),
                Obx(
                  () => listTileButton(
                    icon: Icon(
                      _controller.isDark.value
                          ? Icons.light_mode
                          : Icons.dark_mode,
                    ),
                    title: _controller.isDark.value
                        ? "Light Mode"
                        : "Dark Mode",
                    onTap: () async {
                      await _controller.changeThemeMode();
                    },
                  ),
                ),
                SizedBox(height: 5),
                listTileButton(
                  icon: Icon(Icons.logout),
                  title: "Log Out",
                  textColor: Colors.pink,
                  iconColor: Colors.pink,
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget listTileButton({
    required Icon icon,
    required String title,
    Icon? trailingIcon,
    Color? iconColor,
    Color? textColor,
    GestureTapCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: icon,
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      trailing: trailingIcon,
      iconColor: iconColor,
      textColor: textColor,
    );
  }
}
