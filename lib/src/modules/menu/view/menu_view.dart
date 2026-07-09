import 'package:bubble_level_app/src/core/ads/banner_ads/banner_ad_widget.dart';
import 'package:bubble_level_app/src/modules/menu/widgets/manu_header_widet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/menu_controller.dart';
import '../widgets/menu_tile_widget.dart';
import '../widgets/premium_banner_widget.dart';

class MenuView extends GetView<AppMenuController> {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const MenuHeaderWidget(),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: controller.closeMenu,
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 238, 235, 235),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 24,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 47),

                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(20),
                    child: Image.asset(
                      'asset/images/app_icon.png',
                      height: 90,
                      width: 90,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Bubble Level',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
                  ),

                  const SizedBox(height: 24),

                  PremiumBannerWidget(onTap: controller.openPremiumScreen),

                  const SizedBox(height: 24),

                  Divider(color: Colors.grey.shade300),

                  const SizedBox(height: 16),

                  Expanded(
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: controller.menuItems.length,
                      itemBuilder: (_, index) {
                        return MenuTileWidget(
                          item: controller.menuItems[index],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BannerAdWidget(screen: BannerAdScreen.other),
    );
  }
}
