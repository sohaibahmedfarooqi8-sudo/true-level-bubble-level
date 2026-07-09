import 'package:bubble_level_app/src/core/ads/ad_initializer.dart';
import 'package:bubble_level_app/src/core/ads/app_navigation_ad_observer.dart';
import 'package:bubble_level_app/src/core/ads/interstitial_ads/interstitial_ad_service.dart';
import 'package:bubble_level_app/src/core/ads/rewarded_ad/rewarded_ad_service.dart';
import 'package:bubble_level_app/src/core/app_open_ad/app_open_ad_service.dart';
import 'package:bubble_level_app/src/core/services/remote_config_service.dart';
import 'package:bubble_level_app/src/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AdInitializer.initialize();

  // RemoteConfig pehle await hoga, phir InterstitialAd
  await Get.putAsync(() => RemoteConfigService().init());

  Get.put(RewardedAdService());
  Get.put(InterstitialAdService(), permanent: true);
  Get.put(AppOpenAdService());

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'True Level - Bubble Level',
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      // ✅ This triggers interstitial on every navigation automatically
      routingCallback: AppNavigationAdObserver.onRouteChanged,
    );
  }
}
