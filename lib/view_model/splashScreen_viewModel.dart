import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gourmet_ai/res/routes/routes.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../res/routes/routes_name.dart';
import '../services/storage_service.dart';

class SplashscreenViewmodel extends GetxController {
    final StorageService storage = StorageService();

    @override
  void onInit() {
      super.onInit();
      navigate(); // 👈 called automatically when splash loads
    }

  Future<String> getInitialRoute() async{
    final prefs =await SharedPreferences.getInstance();

    bool firstLaunch=prefs.getBool('isFirstLaunch')?? true;
    if(firstLaunch){
      return '/auth';
    }
    return '/home';
  }

  Future<void> isLogined(BuildContext context) async {
    bool isSkipped= await storage.isSkipped();
    FirebaseAuth auth=FirebaseAuth.instance;
      final user=auth.currentUser;
      if(user!=null){
        SessionController().userId=user.uid.toString();
        Timer(Duration(seconds: 3),()=> Get.offAllNamed(RoutesName.homeView));
      }
      else if(isSkipped){
        Timer(Duration(seconds: 3),()=> Get.offAllNamed(RoutesName.homeView));
      }
      else{
        Timer(Duration(seconds: 3),()=> Get.offAllNamed(RoutesName.signView));

      }

  }
  Future<void> navigate()async {
    await Future.delayed(const Duration(seconds: 3));

    bool isLogged= await storage.isLoggedIn();
    // bool isFirst= await storage.isFirstLaunch();
    bool isSkipped= await storage.isSkipped();

    if(isSkipped){
      Get.offAllNamed(RoutesName.homeView);
    }
    else if(isLogged){
      Get.offAllNamed(RoutesName.homeView);
    }
    else{
      Get.offAllNamed(RoutesName.signView);

    }

  }
}