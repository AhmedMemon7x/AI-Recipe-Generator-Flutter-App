import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gourmet_ai/res/routes/routes.dart';
import 'package:gourmet_ai/res/routes/routes_name.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:gourmet_ai/view/bottom_nav/bottom_nav_view.dart';
import 'package:gourmet_ai/view_model/SignUp_view_model.dart';
import 'package:gourmet_ai/view_model/bottom_nav_view_model.dart';
import 'package:gourmet_ai/view_model/profile_view_model/profile_view_model.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await SessionController().restoreSession();
  Get.put(BottomNavViewModel()); // ✅ register before HomeScreen loads
  Get.put(AuthViewModel()); // ✅ register before HomeScreen loads
  Get.put(ProfileViewModel()); // ✅ register before HomeScreen loads

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return GetMaterialApp(
      initialRoute: RoutesName.splashScreen,
      getPages: AppRoutes.appRoute(),
      // home:   BottomNavView(),
       );
  }
}

