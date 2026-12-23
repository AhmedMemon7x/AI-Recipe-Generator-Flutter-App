import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';
import 'package:gourmet_ai/res/components/round_button.dart';
import 'package:gourmet_ai/view/home_screen/widget/RecipeCard.dart';
import 'package:gourmet_ai/view/home_screen/widget/drawer.dart';
import 'package:gourmet_ai/view/home_screen/widget/home_textField.dart';
import 'package:gourmet_ai/view/home_screen/widget/ingredientChip.dart';
import 'package:gourmet_ai/view/home_screen/widget/seasonalRecipeCard.dart';
import 'package:gourmet_ai/view/recipeDetail_view/recipeDetail_view.dart';
import 'package:gourmet_ai/view/userProfile_screen/userProfile_screen.dart';
import 'package:gourmet_ai/view_model/services/session_controller.dart';
import '../../res/font_sizes/font_sizes.dart';
import '../../services/storage_service.dart';
import '../../view_model/bottom_nav_view_model.dart';
import '../../view_model/home_view_model.dart';
import '../../view_model/profile_view_model/profile_view_model.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final  vm =Get.put(HomeViewModel());
    final controller = Get.find<BottomNavViewModel>();
    final ingredientController = TextEditingController();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      drawer: const GourmetDrawer(),
      backgroundColor: AppColors.tertiary,
      appBar: AppBar(
        backgroundColor: AppColors.whiteSmokeColor,
        title: Text(
          "Gourmet AI",
          // SessionController().userId.toString(),
          style: GoogleFonts.plusJakartaSans(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: GetBuilder<ProfileViewModel>(
              builder: (profileVM) => GestureDetector(
                onTap: () {
                  controller.onTabChange(2);
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  child: ClipOval(
                    child: profileVM.image == null
                        ? const Icon(Icons.person_2_outlined)
                        : Image.file(
                      File(profileVM.image!.path),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            onPressed: () {
              controller.onTabChange(2);
            },
          ),
        ],
      ),
      
      // ✅ CustomScrollView replaces nested ListView + shrinkWrap
      body: SafeArea(
        child: CustomScrollView(
          slivers: [

            // ✅ All static content in one SliverToBoxAdapter
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.02),

                    // Hero heading
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "What's in your ",
                            style: GoogleFonts.plusJakartaSans(
                              height: 0.8,
                              fontSize: width * 0.1,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text: "Kitchen?",
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: width * 0.1,
                              fontWeight: FontWeight.w500,
                              fontStyle: FontStyle.italic,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Search box
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.tertiary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        child: Column(
                          children: [
                            HomeTextfield(
                              controller: ingredientController,
                              hintText: "Enter ingredients e.g: Tomato, Potato",
                              prefixIcon: Icons.storefront_outlined,
                              onSubmitted: (val) {
                                if (val.trim().isNotEmpty) {
                                  vm.addIngredient(val.trim());
                                  ingredientController.clear();
                                }
                              },
                            ),
                            SizedBox(height: height * 0.01),
                            Obx(() {
                              if (vm.ingredients.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return SizedBox(
                                width: double.infinity,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 6,
                                      alignment: WrapAlignment.start, // ✅ forces chips to start from left
                                      children: vm.ingredients
                                          .asMap()
                                          .entries
                                          .map(
                                            (e) => Chip(
                                          label: Text(
                                            e.value,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          deleteIcon: const Icon(
                                            Icons.close,
                                            size: 16,
                                          ),
                                          onDeleted: () =>
                                              vm.removeIngredient(e.key),
                                          backgroundColor:
                                          AppColors.primary.withOpacity(0.1),
                                          deleteIconColor: AppColors.primary,
                                          labelStyle: TextStyle(
                                            color: AppColors.primary,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(20),
                                            side: BorderSide(
                                              color: AppColors.primary
                                                  .withOpacity(0.3),
                                            ),
                                          ),
                                        ),
                                      )
                                          .toList(),
                                    ),
                                    // ✅ CHANGE 5: Clear all button — only shows when chips exist
                                    // Align(
                                    //   alignment: Alignment.centerRight,
                                    //   child: TextButton(
                                    //     onPressed: vm.clearIngredients,
                                    //     child: Text(
                                    //       "Clear all",
                                    //       style: GoogleFonts.plusJakartaSans(
                                    //         color: Colors.red.shade400,
                                    //         fontSize: 12,
                                    //         fontWeight: FontWeight.w500,
                                    //       ),
                                    //     ),
                                    //   ),
                                    // ),
                                  ],
                                ),
                              );
                            }),

                            SizedBox(height: height * 0.01),
                            Obx(() => RoundButton(
                              title: vm.isLoading.value
                                  ? "Finding Recipes..."
                                  : "Find Recipe",
                              buttonColor: AppColors.secondary,
                              width: double.infinity,
                              height: 65,
                              onPress: vm.isLoading.value
                                  ? null
                                  : () {
                                // ✅ Add typed text first if user forgot to press enter
                                if (ingredientController.text
                                    .trim()
                                    .isNotEmpty) {
                                  vm.addIngredient(
                                      ingredientController.text.trim());
                                  ingredientController.clear();
                                }
                                vm.fetchRecipes();
                              },
                            )),
                            Obx(() {
                              if (vm.errorMessage.value.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  vm.errorMessage.value,
                                  style: GoogleFonts.plusJakartaSans(
                                    color: Colors.red.shade500,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.02),

                    Obx(() {
                      // ── State 1: Before search ─────────────────────────────
                      if (vm.ingredients.isEmpty && vm.recipes.isEmpty && !vm.isLoading.value) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            SizedBox(height: height*0.03),

                            // Icon
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withOpacity(0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.soup_kitchen_outlined,
                                size: 40,
                                color: AppColors.secondary,
                              ),
                            ),
                            SizedBox(height: height*0.01),

                            Center(
                              child: Text(
                                "What's in your kitchen?",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: width * 0.063,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),

                            Center(
                              child: Text(
                                "Tell us what ingredients you have and our AI chef\nwill suggest the best recipes you can make right now.",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: width * 0.037,
                                  color: AppColors.greyColor,
                                  height: 1.6,
                                ),
                              ),
                            ),


                            const SizedBox(height: 10),
                          ],
                        );
                      }

                      // ── State 2: Loading ───────────────────────────────────
                      if (vm.isLoading.value) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 10),

                            // Animated icon ring
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.08),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: CircularProgressIndicator(
                                  color: AppColors.primary,
                                  strokeWidth: 2.5,
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            Center(
                              child: Text(
                                "Finding your recipes...",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: width * 0.055,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ),

                            const SizedBox(height: 8),

                            Center(
                              child: Text(
                                "Our AI chef is analyzing your ingredients\nand preparing the perfect recipe suggestions for you.",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: width * 0.033,
                                  color: AppColors.greyColor,
                                  height: 1.6,
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),
                          ],
                        );
                      }

                      // ── State 3: Results found ─────────────────────────────
                      if (vm.recipes.isNotEmpty) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Matching recipes",
                                        style: GoogleFonts.plusJakartaSans(
                                          fontSize: width * 0.06,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding:
                                    const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                          color: AppColors.primary.withOpacity(0.3), width: 1),
                                    ),
                                    child: Text(
                                      "${vm.recipes.length} found",
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: width*0.04,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 6),

                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                "Based on your ingredients — tap any recipe to explore\nfull details, steps, and nutritional info.",
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: width * 0.033,
                                  color: AppColors.greyColor,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      // ── State 4: No results ────────────────────────────────
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 10),

                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.search_off_outlined,
                              size: 38,
                              color: AppColors.greyColor,
                            ),
                          ),

                          const SizedBox(height: 16),

                          Center(
                            child: Text(
                              "No recipes found",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: width * 0.055,
                                fontWeight: FontWeight.w700,
                                color: Colors.black87,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "We couldn't find any recipes with those ingredients.\nTry adding more items or use common pantry staples\nlike eggs, flour, or rice.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: width * 0.033,
                              color: AppColors.greyColor,
                              height: 1.6,
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Retry button
                          GestureDetector(
                            onTap: vm.clearIngredients,
                            child: Container(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: AppColors.primary.withOpacity(0.3), width: 0.5),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.refresh_outlined,
                                      size: 15, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  Text(
                                    "Start over",
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),
                        ],
                      );
                    }),
                    // Text(
                    //   "Matching Recipes",
                    //   style: TextStyle(
                    //     fontSize: width*0.07,
                    //     fontWeight: FontWeight.w800,
                    //     height: 1.1,
                    //   ),
                    // ),
                    //
                    // SizedBox(height: height*0.005),
                    //
                    // /// DESCRIPTION
                    // Text(
                    //   "We have found 12 curated dishes tailored to\nyour taste profile.",
                    //   maxLines: 2,
                    //   overflow: TextOverflow.ellipsis,
                    //   style: TextStyle(
                    //     color: Colors.grey.shade600,
                    //     fontSize: width*0.04,
                    //     fontWeight: FontWeight.w500,
                    //     height: 1.5,
                    //   ),
                    // ),
                    // Obx(() {
                    //   if (!vm.isLoading.value) return const SizedBox.shrink();
                    //   return Padding(
                    //     padding: const EdgeInsets.symmetric(vertical: 20),
                    //     child: Center(
                    //       child: Column(
                    //         children: [
                    //           SizedBox(height: height * 0.02),
                    //           CircularProgressIndicator(
                    //             color: AppColors.primary,
                    //           ),
                    //           const SizedBox(height: 12),
                    //           Text(
                    //             "Finding the best recipes for you...",
                    //             style: GoogleFonts.plusJakartaSans(
                    //               color: AppColors.greyColor,
                    //               fontSize: 13,
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   );
                    // }),
                  ],
                ),
              ),
            ),

            // ✅ Recipe list as a proper Sliver — no shrinkWrap, no freeze
            Obx(() {
              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                sliver: SliverList.builder(
                  itemCount: vm.recipes.length,
                  itemBuilder: (context, index) {
                    final recipe = vm.recipes[index];

                    // ✅ Obx only wraps the card, not the whole list
                    return Obx(() {
                      final isFav = vm.favouriteList
                          .any((r) => r.title == recipe.title);


                      return RecipeCard(
                        image: recipe.imageUrl,
                        title: recipe.title,
                        description: recipe.description,
                        time: recipe.cookingTime,
                        category: recipe.category,
                        tags: recipe.tags,
                        isFav: isFav,
                        onBookmarkTap: () {
                          vm.toggleFavorite(recipe);
                        } ,
                        onTap: (){
                          Get.to(
                                  ()=> RecipeDetailView(recipe: recipe)
                          );
                        },
                      );
                    });
                  },
                ),
              );
            }),

            // Bottom padding sliver
            const SliverToBoxAdapter(
              child: SizedBox(height: 24),
            ),
          ],
        ),
      ),
    );
  }
}