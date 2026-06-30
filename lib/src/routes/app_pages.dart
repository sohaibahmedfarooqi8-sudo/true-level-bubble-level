import 'package:bubble_level_app/src/modules/altitude/bindings/altitude_bindings.dart';
import 'package:bubble_level_app/src/modules/altitude/view/altitude_view.dart';
import 'package:bubble_level_app/src/modules/bubble_level/bindings/bubble_level_binding.dart';
import 'package:bubble_level_app/src/modules/bubble_level/view/bubble_level_view.dart';
import 'package:bubble_level_app/src/modules/home/binding/home_binding.dart';
import 'package:bubble_level_app/src/modules/home/view/home_view.dart';
import 'package:bubble_level_app/src/modules/language/bindings/language_binding.dart';
import 'package:bubble_level_app/src/modules/language/view/language_view.dart';
import 'package:bubble_level_app/src/modules/laser_level/bindings/laser_level_bindings.dart';
import 'package:bubble_level_app/src/modules/laser_level/view/laser_level_view.dart';
import 'package:bubble_level_app/src/modules/light_meter/bindings/light_meter_bindings.dart';
import 'package:bubble_level_app/src/modules/light_meter/view/light_meter_view.dart';
import 'package:bubble_level_app/src/modules/menu/bindings/menu_binding.dart';
import 'package:bubble_level_app/src/modules/menu/view/menu_view.dart';
import 'package:bubble_level_app/src/modules/notes/bindings/notes_binding.dart';
import 'package:bubble_level_app/src/modules/notes/view/notes_list_view.dart';
import 'package:bubble_level_app/src/modules/notes/view/write_note_view.dart';
import 'package:bubble_level_app/src/modules/pendulum/bindings/pendulum_bindings.dart';
import 'package:bubble_level_app/src/modules/pendulum/view/pendulum_view.dart';
import 'package:bubble_level_app/src/modules/plumb_level/bindings/plumb_level_binding.dart';
import 'package:bubble_level_app/src/modules/plumb_level/view/plumb_level_view.dart';
import 'package:bubble_level_app/src/modules/pro/bindings/pro_binding.dart';
import 'package:bubble_level_app/src/modules/pro/view/pro_view.dart';
import 'package:bubble_level_app/src/modules/protractor/view/protrector_view.dart';
import 'package:bubble_level_app/src/modules/ruler/bindings/ruler_binding.dart';
import 'package:bubble_level_app/src/modules/ruler/view/ruler_view.dart';
import 'package:get/get.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/view/onboarding_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/view/splash_view.dart';
import 'app_routes.dart';
import 'package:bubble_level_app/src/modules/protractor/bindings/protrector_binding.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.splash;

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.language,
      page: () => const LanguageView(),
      binding: LanguageBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.pro,
      page: () => const ProView(),
      binding: ProBinding(),
      transition: Transition.downToUp, // nice slide-up feel for a "push"
    ),
    GetPage(
      name: AppRoutes.menu,
      page: () => const MenuView(),
      binding: MenuBinding(),
      transition: Transition.downToUp, // nice slide-up feel for a "push"
    ),
    GetPage(
      name: AppRoutes.notes,
      page: () => const NotesListView(),
      binding: NotesBinding(),
    ),
    GetPage(
      name: AppRoutes.writeNote,
      page: () => const WriteNoteView(),
      // no binding here — reuses NotesController already created by NotesBinding
    ),
    GetPage(
      name: AppRoutes.ruler,
      page: () => const RulerView(),
      binding: RulerBinding(),
      // no binding here — reuses NotesController already created by NotesBinding
    ),
    GetPage(
      name: AppRoutes.altitude,
      page: () => const AltitudeView(),
      binding: AltitudeBinding(),
    ),
    GetPage(
      name: AppRoutes.pendulum,
      page: () => const PendulumView(),
      binding: PendulumBinding(),
    ),
    GetPage(
      name: AppRoutes.bubbleLevel, // Add this to AppRoutes
      page: () => const BubbleLevelView(),
      binding: BubbleLevelBinding(),
    ),
    GetPage(
      name: AppRoutes.plumblevel,
      page: () => const PlumbLevelView(),
      binding: PlumbLevelBinding(),
    ),
    GetPage(
      name: AppRoutes.protractor,
      page: () => const ProtractorView(),
      binding: ProtractorBinding(),
    ),
    GetPage(
      name: AppRoutes.lightMeter,
      page: () => const LightMeterView(),
      binding: LightMeterBinding(),
    ),
    GetPage(
      name: AppRoutes.laserLevel,
      page: () => const LaserLevelView(),
      binding: LaserLevelBinding(),
    ),
  ];
}
