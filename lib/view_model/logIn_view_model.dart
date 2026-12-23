import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';
import '../res/routes/routes_name.dart';
import '../services/storage_service.dart';
import '../utils/utils.dart';

class LoginViewmodel extends GetxController{
  final StorageService storage = StorageService();

  final formKey = GlobalKey<FormState>();
  FirebaseAuth auth=FirebaseAuth.instance;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  RxBool isloading =false.obs;
  RxBool get loading=> isloading;
  RxBool isHide =true.obs;
  RxBool get hide=> isHide;

  changeHide(){
    if(isHide.value){
      isHide.value=false;
    }
    else{
      isHide.value=true;
    }
  }

  setLoading(bool val){
    isloading.value=val;
  }

  void login(String email, String pass) async {
    if (formKey.currentState!.validate()) {
      setLoading(true);
      try {
        auth.signInWithEmailAndPassword(
            email: email,
            password: pass
        ).then((value) async =>
        {
          SessionController().saveSession(value.user!.uid),
        // SessionController().userId=value.user!.uid.toString(),
            await storage.login(),
            Get.offAllNamed(RoutesName.homeView),
        setLoading(false),
          // Utils.snackBar("User Created Successfully",""),
        }).onError((error, stackTrace)=> {
          setLoading(false),
          Utils.snackBar("Error", error.toString()),
        });

      } on FirebaseAuthException catch (e) {
        setLoading(false);
        Utils.snackBar(e.message ?? "Login Failed","");
      }

    }
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your email";
    }

    if (!GetUtils.isEmail(value.trim())) {
      return "Please enter a valid email";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a password";
    }

    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }

    return null;
  }

  // void login() {
  //   if (formKey.currentState!.validate()) {
  //     // API Call
  //     Get.snackbar("Success", "Account Login");
  //   }
  // }

  // Future<void> login() async {
  //   await storage.login();
  //   Get.offAllNamed(RoutesName.homeView);
  // }

  Future<void> skip() async {
    await storage.setFirstDone();
    Get.offAllNamed(RoutesName.homeView);
  }

  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}