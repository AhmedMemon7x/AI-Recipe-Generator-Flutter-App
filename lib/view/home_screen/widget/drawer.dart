import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/font_sizes/font_sizes.dart';
import 'package:gourmet_ai/view/favouriteDish_screen/favouriteDish_screen.dart';
import 'package:gourmet_ai/view/userProfile_screen/userProfile_screen.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../res/colors/app_colors.dart';
import '../../../res/components/ComingSoonDialog.dart';
import '../../../res/routes/routes_name.dart';
import '../../../services/storage_service.dart';
import '../../../view_model/SignUp_view_model.dart';
import '../../../view_model/bottom_nav_view_model.dart';
import '../../../view_model/profile_view_model/profile_view_model.dart';

class GourmetDrawer extends StatelessWidget {
  const GourmetDrawer({super.key});

  @override
  Widget build(BuildContext context)  {
    // final prefs =SharedPreferences.getInstance();
    final vm = Get.find<AuthViewModel>();
    final ref=FirebaseDatabase.instance.ref('User');
    final bottonVM = Get.find<BottomNavViewModel>();

    final profileVM = Get.find<ProfileViewModel>();

    final width2 = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final profileSize = width2 * 0.25;

    return Drawer(
      backgroundColor: AppColors.whiteSmokeColor,
      width: width2 > 700
          ? 350
          : width2 * .82,
      child: SafeArea(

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
                      /// HEADER
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: width2 * .05,
                          vertical: height * .02,
                        ),
                        child: Row(
                          children: [
                            Text(
                              "GourmetAI",
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: AppFontSizes.large(width2),
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(
                                Icons.close,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                      ),
                  
                      /// PROFILE IMAGE
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: profileSize.clamp(80.0, 120.0),
                            height: profileSize.clamp(80.0, 120.0),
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
                                  child: Icon(Icons.person_2_outlined, size: profileSize * 0.7,color: AppColors.neutral,),
                                )
                                    : Image.file(
                                  File(profileVM.image!.path),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          //
                          // Positioned(
                          //   bottom: 5,
                          //   right: -5,
                          //   child: Container(
                          //     height: 52,
                          //     width: 52,
                          //     decoration: BoxDecoration(
                          //       color: const Color(0xFFF59245),
                          //       border: Border.all(
                          //         color: Colors.white,
                          //         width: 3,
                          //       ),
                          //       shape: BoxShape.circle,
                          //     ),
                          //     child: const Icon(
                          //       Icons.star_border,
                          //       color: Colors.white,
                          //     ),
                          //   ),
                          // )
                        ],
                      ),
                  
                      const SizedBox(height: 10),
                  
                      Text(
                         isGuest ? "Guest User" : map['userName'],
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: AppFontSizes.large(width2),
                          fontWeight: FontWeight.w700,
                          color: AppColors.neutral,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.lightGreen,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.workspace_premium_outlined,
                              size: 20,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Premium Member",
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                  
                      SizedBox(height: height*0.01),
                  
                      const Divider(height: 1),
                  
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 5,
                        ),
                        child: Column(
                          children: [
                            _menuTile(
                              icon: Icons.menu_book_outlined,
                              title: "My Cookbook",
                              onTap: () {
                                bottonVM.onTabChange(1);
                              },
                            ),
                  
                            // const SizedBox(height: 18),
                  
                            _menuTile(
                              icon: Icons.calendar_month_outlined,
                              title: "Meal Planner",
                              onTap: () => ComingSoonDialog.show(),
                            ),
                  
                            _menuTile(
                              icon: Icons.shopping_basket_outlined,
                              title: "Grocery List",
                              onTap: () => ComingSoonDialog.show(),
                            ),
                  
                            _menuTile(
                              icon: Icons.auto_graph,
                              title: "Nutrition Insights",
                              onTap: () => ComingSoonDialog.show(),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFE6D8),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  "AI",
                                  style: TextStyle(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                  
                            const Divider(height: 20),
                  
                            _menuTile(
                              icon: Icons.settings_outlined,
                              title: "Settings",
                              onTap: () {
                                bottonVM.onTabChange(2);
                              },
                  
                            ),
                  
                            _menuTile(
                              icon: Icons.help_outline,
                              title: "Help & Support",
                              onTap: () => ComingSoonDialog.show(),
                            ),
                            SizedBox(height: height*0.02),
                  
                            Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: FutureBuilder<bool>(
                                future: vm.storage.isLoggedIn(),
                                builder: (context, snapshot) {
                                  final isLoggedIn = snapshot.data ?? false;
                  
                                  return InkWell(
                                    onTap: () async {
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
                                        print("s");
                                        Get.offAllNamed(RoutesName.signView);
                                      }
                                    },
                                    child: Row(
                                      children: [
                                        Icon(
                                          isLoggedIn ? Icons.logout : Icons.login,
                                          color: Colors.red,
                                        ),
                                        const SizedBox(width: 12),
                                        Text(
                                          isLoggedIn ? "Logout" : "Sign Up",
                                          style: GoogleFonts.plusJakartaSans(
                                            color: Colors.red,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                  
                            SizedBox(height: height*0.04),
                  
                            Text(
                              "GourmetAI v2.4.0",
                              style: GoogleFonts.plusJakartaSans(
                                color: Colors.grey.shade600,
                                fontSize: AppFontSizes.small(width2),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              }
              else{
              return Center(child: Text("Something Went Wrong",style: GoogleFonts.plusJakartaSans(fontSize: 30,fontWeight: FontWeight.bold),),);
              }
            }
        ),
      ),
    );
  }

  static Widget _menuTile({

    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,

  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.only(
        right: 10,
        left: 10,
        top: 3,
      ),
      leading: Icon(
        icon,
        size: 30,
        color: Colors.black54,
      ),
      title: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: trailing,
    );
  }
}