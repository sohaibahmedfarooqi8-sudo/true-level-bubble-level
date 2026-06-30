import 'package:bubble_level_app/src/modules/menu/model/menu_item_model.dart';
import 'package:bubble_level_app/src/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppMenuController extends GetxController {
  final List<MenuItemModel> menuItems = const [
    MenuItemModel(title: 'Rate Us', iconPath: 'asset/images/rate_us_icon.png'),

    MenuItemModel(title: 'Share App', icon: Icons.share_outlined),

    MenuItemModel(
      title: 'More Apps',
      iconPath: 'asset/images/more_apps_icon.png',
    ),

    MenuItemModel(
      title: 'Privacy Policy',
      iconPath: 'asset/images/privacy_policy_icon.png',
    ),
  ];

  void closeMenu() {
    Get.back();
  }

  void openPremiumScreen() {
    Get.toNamed(AppRoutes.pro);
    // Get.toNamed(AppRoutes.premium);
  }
}
