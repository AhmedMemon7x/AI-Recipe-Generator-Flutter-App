import 'package:badges/badges.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';
import 'package:gourmet_ai/res/components/app_background.dart';

import '../../view_model/splashScreen_viewModel.dart';

class SplashScreen extends StatelessWidget {
   SplashScreen({super.key});
  final SplashscreenViewmodel controller = Get.put(SplashscreenViewmodel());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,

         body: AppBackground(child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           // crossAxisAlignment: CrossAxisAlignment.center,
           children: [
             Spacer(),
             Center(
               child: badges.Badge(
                 badgeContent: Icon(Icons.auto_awesome,size: 15,color: AppColors.whiteColor,),
                 badgeStyle: badges.BadgeStyle(
                   badgeColor: AppColors.secondary,
                 ),
                 child: Container(
                   width: 80,
                   height: 80,
                   decoration: BoxDecoration(
                     color: AppColors.primary,
                     borderRadius: BorderRadius.circular(15),
                   ),
                   child:Icon(Icons.restaurant,color: AppColors.whiteColor,size: 45,),
                 ),
               ),
             ).animate(
               onPlay: (controller) => controller.repeat(reverse: true),
             )
                 .moveY(
               begin: -8,
               end: 8,
               duration: 2.seconds,
               curve: Curves.easeInOut,
             )
                 .scale(
               begin: Offset(0.98, 0.98),
               end: Offset(1.02, 1.02),
               duration: 2.seconds,
               curve: Curves.easeInOut,
             ),
             SizedBox(height: 20,),
             Text("Gourmet Ai",style: GoogleFonts.lora(
                 color: AppColors.primary,fontSize: 40,fontWeight: FontWeight.w700
             ),),
             Text("CULINARY INTELLIGENCE",style: GoogleFonts.plusJakartaSans(color: AppColors.primary,fontSize: 16,letterSpacing: 3,fontWeight: FontWeight.bold),),
             Divider(
               color: AppColors.secondary,
               radius: BorderRadius.circular(12),
               height: 30,
               thickness: 3.5,
               indent: 170,
               endIndent: 170,
             ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Container(
                       decoration: BoxDecoration(
                         color: AppColors.whiteColor,
                         borderRadius:BorderRadius.circular(16),
                       ),
                       width: 180,
                       height: 30,
                       child: Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Icon(Icons.more_horiz_outlined),
                           Text("POWERED BY AI",style: GoogleFonts.plusJakartaSans(
                             letterSpacing: 2,
                             color: AppColors.primary,
                             fontSize: 10,
                             fontWeight: FontWeight.bold
                           ),),
                         ],
                       ),

                                ),
                ),



           ],
         ),)
    ));
  }
}
