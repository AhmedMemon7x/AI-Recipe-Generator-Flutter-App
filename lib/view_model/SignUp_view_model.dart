import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';

import '../res/routes/routes_name.dart';
import '../services/storage_service.dart';
import '../utils/utils.dart';

class AuthViewModel extends GetxController {
  FirebaseAuth auth=FirebaseAuth.instance;
  DatabaseReference ref= FirebaseDatabase.instance.ref().child("User");
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  RxBool isChecked =false.obs;
  final StorageService storage = StorageService();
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

  ChangeCheck(){
    if(isChecked.value){
      isChecked.value=false;
    }
    else{
      isChecked.value=true;
    }
  }

  Future<void> skipSignUp() async {
    await storage.setSkipped();
    Get.offAllNamed(RoutesName.homeView);
  }

  bool validateTerms() {
    if (!isChecked.value) {
      Get.snackbar(
        "Terms Required",
        "Please accept the Terms and Conditions",
      );
      return false;
    }
    return true;
  }

  void signup(String userName ,String email, String pass) async {
    if (formKey.currentState!.validate()) {
      if (!validateTerms()) {
        return;
      }

      setLoading(true);
      try {
       await auth.createUserWithEmailAndPassword(
            email: email,
            password: pass
        ).then((value) async =>
        {
          SessionController().saveSession(value.user!.uid),
          // SessionController().userId=value.user!.uid.toString(),
          await ref.child(value.user!.uid.toString()).set({
              'uid':value.user!.uid.toString(),
              'userName':userName,
              'email':value.user!.email.toString(),
              'phone':"",
              'profileImg':""
          }).then((onValue)  async {
            setLoading(false);
            await storage.login();

            Get.offAllNamed(RoutesName.homeView);
            Utils.snackBar("UserCreated","");
            // print("s");


          }).onError((error,stackTrace){
            setLoading(false);
            Utils.snackBar("Error", error.toString());

          }),
          // Utils.snackBar("User Created Successfully",""),
        }).onError((error, stackTrace)=> {
          setLoading(false),
          Utils.snackBar("Error", error.toString()),
        });

      } on FirebaseAuthException catch (e) {
        setLoading(false);
        Utils.snackBar(e.message ?? "Registration Failed","");
      }

     }
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your full name";
    }

    if (value.trim().length < 3) {
      return "Name must be at least 3 characters";
    }

    return null;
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

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please confirm your password";
    }

    if (value != passwordController.text) {
      return "Passwords do not match";
    }

    return null;
  }

  // void register() {
  //   if (formKey.currentState!.validate()) {
  //     if (!validateTerms()) {
  //       return;
  //     }
  //     // API Call
  //     Get.snackbar("Success", "Account Created");
  //   }
  //
  // }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}