import 'package:get/get.dart';
import 'package:gourmet_ai/res/routes/routes_name.dart';
import 'package:gourmet_ai/view/home_screen/home_screen.dart';
import 'package:gourmet_ai/view/splash_screen/splash_screen.dart';

import '../../view/bottom_nav/bottom_nav_view.dart';
import '../../view/signIn_screen/signIn_screen.dart';
import '../../view/signUp_screen/signUp_screen.dart';

class AppRoutes{
static appRoute()=>[
  GetPage(
      name: RoutesName.splashScreen,
      page: ()=>SplashScreen(),
      transitionDuration:Duration(milliseconds: 250),
      transition:Transition.leftToRightWithFade,
  ),
  GetPage(
    name: RoutesName.loginView,
    page: ()=>SignupScreen(),
    transitionDuration:Duration(milliseconds: 250),
    transition:Transition.leftToRightWithFade,
  ),
  GetPage(
    name: RoutesName.signView,
    page: ()=>SigninScreen(),
    transitionDuration:Duration(milliseconds: 250),
    transition:Transition.leftToRightWithFade,
  ),
  GetPage(
    name: RoutesName.homeView,
    page: ()=>BottomNavView(),
    transitionDuration:Duration(milliseconds: 250),
    transition:Transition.leftToRightWithFade,
  ),
    ];
}