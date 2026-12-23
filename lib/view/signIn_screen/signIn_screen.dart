import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';
import 'package:gourmet_ai/res/components/AppTextField.dart';

import '../../res/components/round_button.dart';
import '../../res/font_sizes/font_sizes.dart';
import '../../res/routes/routes_name.dart';
import '../../view_model/SignUp_view_model.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.put(AuthViewModel());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body:
      SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * .05,
            vertical: height * .02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: (height * .025).clamp(15.0, 30.0),
              ),
              Center(
                child: Text("Start Your Culinary Journey", style: GoogleFonts.plusJakartaSans(
                  fontSize: AppFontSizes.title(width),fontWeight: FontWeight.bold),textAlign: TextAlign.center,),
              ),
              SizedBox(height: height*0.005,),
              Center(
                child:

                Text("Create your account to unlock personalized\nrecipe intelligence",style: GoogleFonts.plusJakartaSans(
                fontSize: AppFontSizes.medium(width),fontWeight: FontWeight.w500),textAlign: TextAlign.center,),
              ),
              SizedBox(height: height*0.03,),
              Form(
                  key: vm.formKey,
                  child: Column(children: [
              AppTextField(label: "Full Name", hintText: "Enter Full Name",prefixIcon: Icons.person_2_outlined, controller: vm.fullNameController,  validator: vm.validateName),
              SizedBox(height: height*0.01,),
              AppTextField(label: "Email", hintText: "Enter Email",prefixIcon: Icons.email_outlined,controller: vm.emailController,
                keyboardType: TextInputType.emailAddress,
                validator: vm.validateEmail,),
              SizedBox(height: height*0.01,),
              Obx(
                ()=> AppTextField(label: "Password", hintText: "Enter Password", prefixIcon: Icons.lock_open_outlined,
                  suffixIcon: vm.isHide.value? Icons.visibility_off_outlined:Icons.visibility_outlined,
                  controller: vm.passwordController,
                  obscureText: vm.isHide.value,
                  validator: vm.validatePassword,
                  onSuffixTap: () {
                    vm.changeHide();
                  },

                ),
              ),
              SizedBox(height: height*0.01,),
              Obx(
                ()=> AppTextField(label: "Confirm Password", hintText: "Retype Password", prefixIcon: Icons.lock_open_outlined,
                  suffixIcon: vm.isHide.value? Icons.visibility_off_outlined:Icons.visibility_outlined,
                  obscureText: vm.isHide.value,
                  onSuffixTap: () {
                    vm.changeHide();
                  },
                  controller: vm.confirmPasswordController,
                  validator: vm.validateConfirmPassword,
                ),
              ),

              Transform.translate(
                offset: const Offset(-8, 0), //
                child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(()=>
                    Checkbox(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      side: const BorderSide(
                        color: AppColors.grey100,
                        width: 1.5,
                      ),
                      fillColor:  WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return AppColors.primary;
                        }
                        return AppColors.whiteColor;
                      }),
                      value: vm.isChecked.value,
                      onChanged: (value) {
                        vm.ChangeCheck();
                      },
                    )
                  ),
                  Text(
                    "I agree to the ",
                    style: GoogleFonts.plusJakartaSans(color: AppColors.greyColor,fontSize: AppFontSizes.small(width),fontWeight: FontWeight.w900),
                  ),
                  Text("Terms and Conditions",
                    style: GoogleFonts.plusJakartaSans(color: AppColors.secondary,fontSize: AppFontSizes.small(width),fontWeight: FontWeight.w900),
                  ),
                  ],
                            ),
              ),
                  ],)),
              SizedBox(height:height*0.01 ,),
              Obx(() => RoundButton(
                buttonColor: AppColors.secondary,
                title: "Create Account",
                width: double.infinity,
                loading: vm.loading.value,
                height: height * .07,
                onPress: () {
                  vm.signup(
                    vm.fullNameController.text.trim(),
                    vm.emailController.text.trim(),
                    vm.passwordController.text.trim(),
                  );
                },
              )),
              SizedBox(height:height*0.02,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account? ",style:
                  GoogleFonts.plusJakartaSans(color: AppColors.greyColor,fontSize: AppFontSizes.small(width),fontWeight: FontWeight.bold),),
                  InkWell(
                    onTap: (){
                      Get.toNamed(RoutesName.loginView);
                    },
                    child: Text("Log In",style:
                    GoogleFonts.plusJakartaSans(color: AppColors.secondary,fontWeight: FontWeight.bold,fontSize: 16),),
                  )
                ],
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.secondary,
          // shape: const CircleBorder(),
          child: FittedBox(
            child: Text(
              "Skip",
              style: GoogleFonts.plusJakartaSans(
                color: AppColors.whiteColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          onPressed: (){
                vm.skipSignUp();
          }),
    );
  }
}
