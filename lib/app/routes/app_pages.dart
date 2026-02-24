import 'package:crickbuzz/app/modules/home_screen/home_screen_view.dart';
import 'package:crickbuzz/app/modules/splash/splash_view.dart';
import 'package:get/get.dart';

import '../modules/home_screen/home_screen_binding.dart';
import '../modules/matchdetail/match_detail_binding.dart';
import '../modules/matchdetail/match_detail_view.dart';
import '../modules/seriesmatch/Series_Matches_Binding.dart';
import '../modules/seriesmatch/Series_Matches_View.dart';
import '../modules/splash/splash_binding.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final pages = [
    GetPage(
      name: Routes.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: Routes.HOME,
      page: () => HomeScreenView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: Routes.SERIES_MATCHES,
      page: () => const SeriesMatchesView(),
      binding: SeriesMatchesBinding(),
    ),

    GetPage(
      name: Routes.MATCH_DETAIL,
      page: () => const MatchDetailView(),
      binding: MatchDetailBinding(),
    ),
  ];
}
