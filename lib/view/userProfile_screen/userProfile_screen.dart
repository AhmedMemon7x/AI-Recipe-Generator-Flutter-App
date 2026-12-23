import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';
import 'package:gourmet_ai/res/components/round_button.dart';
import 'package:gourmet_ai/view/userProfile_screen/widget/customTile.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';

import '../../res/components/ComingSoonDialog.dart';
import '../../res/font_sizes/font_sizes.dart';
import '../../res/routes/routes_name.dart';
import '../../view_model/SignUp_view_model.dart';
import '../../view_model/profile_view_model/profile_view_model.dart';

class UserprofileScreen extends StatelessWidget {
   UserprofileScreen({super.key});
   final vm = Get.find<AuthViewModel>();

   final ref=FirebaseDatabase.instance.ref('User');
   final profileVM = Get.find<ProfileViewModel>();

   @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final profileSize = (width * 0.26).clamp(85.0, 120.0);
    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body: SafeArea(
          child:Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.02,
            ),
            child: StreamBuilder(
                stream: ref.child(SessionController().userId.toString()).onValue,
                builder: (context, AsyncSnapshot snapshot){
                  if(!snapshot.hasData){
                    return Center(child: CircularProgressIndicator(),);
                  }
                  else if(snapshot.hasData) {

                    final bool isGuest = snapshot.data?.snapshot?.value == null;
                    final Map<dynamic, dynamic> map = isGuest ? {} : snapshot.data.snapshot.value;
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: profileSize,
                                height: profileSize,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(.08),
                                      blurRadius: 15,
                                    )
                                  ],
                                  ),
                                child: GetBuilder<ProfileViewModel>(
                                  builder: (profileVM) => ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(100),
                                    child: profileVM.image == null
                                        ? Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: AppColors.neutral, width: 4),
                                        borderRadius: BorderRadius.circular(100),
                                        color: Colors.transparent,
                                      ),
                                      child: Icon(Icons.person_2_outlined, color:AppColors.neutral, size: profileSize * .7,),
                                    )
                                        : Image.file(
                                      File(profileVM.image!.path),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: height * .015),
                          Text(
                            // "a",
                            isGuest ? "Guest User" : map['userName'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                              fontSize: AppFontSizes.large(width),
                              fontWeight: FontWeight.w700,
                              color: AppColors.neutral,
                            ),
                          ),
                          SizedBox(height: height*0.01),
                      
                          InkWell(
                            onTap: (){
                              profileVM.pickImage(context);
                            },
                            child: Container(
                              width: width * .42,
                              height: height * .058,
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(color: AppColors.primary,width: 2,style: BorderStyle.solid)
                              ),
                              child: Center(child: Text("Edit Profile",style: GoogleFonts.plusJakartaSans(fontSize: width*0.04,color: AppColors.primary,fontWeight: FontWeight.w600),)),
                            ),
                          ),
                          SizedBox(height: height*0.03,),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              // color: AppColors.primary,
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary
                                  ],
                                ),

                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Column(
                              children: [
                                SizedBox(height: height*0.02,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.workspace_premium,color: AppColors.whiteColor,  size: width * .07,),
                                    Text("Gourmet Pro",style: GoogleFonts.plusJakartaSans(color: AppColors.whiteColor,fontSize: width*0.05,fontWeight: FontWeight.w600),),
                                  ],),
                                SizedBox(height: height*0.004,),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: width * .08,vertical:height*0.003 ),
                                  child: Text(
                                    "Unlock personalized AI nutrition tracking and exclusive seasonal recipes.",
                                    textAlign: TextAlign.center,style: GoogleFonts.plusJakartaSans(color: AppColors.whiteColor,fontSize: width*0.035,fontWeight: FontWeight.w500),
                                  ),
                                ),
                                SizedBox(height: height*0.02,),
                                RoundButton(title: "Upgrade Now", onPress:  () => ComingSoonDialog.show(),width: width*0.45,height: height*0.062,buttonColor: AppColors.whiteColor,textColor: AppColors.primary,),
                                SizedBox(height: height*0.05,),
                              ],
                            ),),
                          SizedBox(height: height*0.015,),
                          CustomTile(
                            icon: Icons.email_outlined,
                            title: "Email Notification",
                            subtitle: "Manage your newsletter",
                            onTap: () => ComingSoonDialog.show(),
                          ),
                          CustomTile(
                            icon: Icons.security,
                            title: "Security",
                            subtitle: "Password & 2FA",
                            onTap: () => ComingSoonDialog.show(),
                          ),
                          SizedBox(height: height*0.015,),
                          FutureBuilder<bool>(
                            future: vm.storage.isLoggedIn(),
                            builder: (context, snapshot) {
                             final isLoggedIn = snapshot.data ?? false;
                      
                             return RoundButton(title: isLoggedIn ? "Log out" : "Sign Up", onPress: ()async {
                              if (isLoggedIn) {
                                await FirebaseAuth.instance.signOut().then((value) async {
                                  await SessionController().clearSession();
                                  await profileVM.clearSavedImage();
                                  await vm.storage.logOut();
                                  // SessionController().userId='';
                                  Get.offAllNamed(RoutesName.loginView);
                                });
                              }
                              if(await vm.storage.isSkipped()){
                                Get.offAllNamed(RoutesName.signView);
                              }
                            },width: double.infinity,height: height*0.07,buttonColor: AppColors.secondary,);
                      
                            }
                          )
                        ],),
                    );
                  }
                  else{
                    return Center(child: Text("Something Went Wrong",style: GoogleFonts.plusJakartaSans(fontSize: 30,fontWeight: FontWeight.bold),),);
                  }
                }
                ),
          )
      ),
    );
  }
}
