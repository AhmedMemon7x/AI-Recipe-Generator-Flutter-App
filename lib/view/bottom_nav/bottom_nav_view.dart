import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gourmet_ai/view/favouriteDish_screen/favouriteDish_screen.dart';
import 'package:gourmet_ai/view/home_screen/home_screen.dart';
import 'package:gourmet_ai/view/signIn_screen/signIn_screen.dart';
import 'package:gourmet_ai/view/signUp_screen/signUp_screen.dart';
import 'package:gourmet_ai/view/userProfile_screen/userProfile_screen.dart';

import '../../res/colors/app_colors.dart';
import '../../view_model/bottom_nav_view_model.dart';

class BottomNavView extends StatelessWidget {
   BottomNavView({super.key});
  // final vm=Get.put(BottomNavViewModel());
   final vm = Get.find<BottomNavViewModel>();

   final List<Widget> screens = [
     HomeScreen(),
     FavouriteDishScreen(),
     UserprofileScreen(),
   ];
   @override
   Widget build(BuildContext context) {
     return Obx(()=>Scaffold(
       body: IndexedStack(
         index: vm.currentIndex.value,
         children: screens,
       ),
       bottomNavigationBar: BottomNavigationBar(
           selectedItemColor: AppColors.secondary,
           unselectedItemColor: AppColors.neutral,

           currentIndex: vm.currentIndex.value,
         onTap: vm.onTabChange,
         backgroundColor: AppColors.whiteSmokeColor,
         items: const [
           BottomNavigationBarItem(
           icon: Icon(Icons.home_outlined,color: AppColors.secondary,),
           activeIcon: Icon(Icons.home,color: AppColors.secondary,),
             label: "Home",

            ),
           BottomNavigationBarItem(
             icon: Icon(Icons.bookmark_border_outlined,color: AppColors.secondary),
             activeIcon: Icon(Icons.bookmark,color: AppColors.secondary,),
             label: "Saved",
           ),
           BottomNavigationBarItem(
             icon: Icon(Icons.person_2_outlined,color: AppColors.secondary),
             activeIcon: Icon(Icons.person,color: AppColors.secondary,),
             label: "Profile",
           ),
         ]
       ),
     ));
   }
 }
