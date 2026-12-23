import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';
import 'package:gourmet_ai/view_model/logIn_view_model.dart';

import '../../res/components/AppTextField.dart';
import '../../res/components/round_button.dart';
import '../../res/font_sizes/font_sizes.dart';
import '../../res/routes/routes_name.dart';
import '../../view_model/SignUp_view_model.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.put(LoginViewmodel());


    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body: Padding(
        padding: EdgeInsets.only(left: 18.0,right: 18.0,top: height * 0.20),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.restaurant_menu,size: 35,color: AppColors.primary,),
                SizedBox(width: 8,),
                Text("Gourmet AI", style: GoogleFonts.plusJakartaSans(
                    fontSize: AppFontSizes.large(width),fontWeight: FontWeight.bold,color: AppColors.primary),textAlign: TextAlign.center,),
              ],
            ),
            SizedBox(height: height*0.01,),
            Text("Welcome Back",style: GoogleFonts.plusJakartaSans(
                fontSize: AppFontSizes.title(width),fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
            Text("Sign in to access your saved recipes\nand AI pantry.",style: GoogleFonts.plusJakartaSans(
                fontSize: AppFontSizes.medium(width),fontWeight: FontWeight.w600,color: AppColors.darkGrey),textAlign: TextAlign.center,),
            SizedBox(height: height*0.032,),
            Form(
                key: vm.formKey,
                child: Column(
              children: [
            AppTextField(label: "Email Address", hintText: "example@gmail.com",prefixIcon: Icons.email_outlined,controller: vm.emailController,
              keyboardType: TextInputType.emailAddress,
              validator: vm.validateEmail,),
            SizedBox(height: height*0.01,),
            Obx(
              ()=> AppTextField(label: "Password", hintText: "*********",prefixIcon: Icons.lock_open_outlined,
                suffixIcon: vm.isHide.value? Icons.visibility_off_outlined:Icons.visibility_outlined,
                obscureText: vm.isHide.value,
                onSuffixTap: () {
                  vm.changeHide();
                },
                controller: vm.passwordController,
                validator: vm.validatePassword,),
            ),
              ],
            )),
            SizedBox(height:height*0.04,),
            Obx(
              ()=> RoundButton(
                buttonColor: AppColors.secondary,
                  title: "Log In",
                  width: double.infinity,
                  height: 70,
                  loading: vm.isloading.value,
                  onPress:  () {
                    vm.login(
                      vm.emailController.text.trim(),
                      vm.passwordController.text.trim(),
                    );
                  },
              ),
            ),
            SizedBox(height:height*0.02,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don,t have an account? ",style:
                GoogleFonts.plusJakartaSans(color: AppColors.greyColor,fontSize: AppFontSizes.small(width),fontWeight: FontWeight.bold),),
                InkWell(
                  onTap: (){
                    Get.toNamed(RoutesName.signView);
                  },
                  child: Text("Sign Up",style:
                  GoogleFonts.plusJakartaSans(color: AppColors.secondary,fontWeight: FontWeight.bold,fontSize: 16),),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
