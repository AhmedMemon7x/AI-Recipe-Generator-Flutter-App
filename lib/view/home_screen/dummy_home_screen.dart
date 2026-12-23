// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:gourmet_ai/res/colors/app_colors.dart';
// import 'package:gourmet_ai/res/components/round_button.dart';
// import 'package:gourmet_ai/view/home_screen/widget/RecipeCard.dart';
// import 'package:gourmet_ai/view/home_screen/widget/drawer.dart';
// import 'package:gourmet_ai/view/home_screen/widget/home_textField.dart';
// import 'package:gourmet_ai/view/home_screen/widget/ingredientChip.dart';
// import 'package:gourmet_ai/view/recipeDetail_view/recipeDetail_view.dart';
// import '../../res/font_sizes/font_sizes.dart';
// import '../../view_model/bottom_nav_view_model.dart';
// import '../../view_model/home_view_model.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final vm = Get.put(HomeViewModel());
//     final controller = Get.find<BottomNavViewModel>();
//     final TextEditingController ingredientController = TextEditingController();
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     final List<String> suggestions = [
//       "Tomato, Chicken",
//       "Chicken, Rice",
//       "Spinach, Egg",
//       "Potato, Onion",
//     ];
//
//     return Scaffold(
//       drawer: const GourmetDrawer(),
//       backgroundColor: AppColors.whiteSmokeColor,
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteColor,
//         title: Text(
//           "Gourmet AI",
//           style: GoogleFonts.plusJakartaSans(
//             color: AppColors.primary,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         centerTitle: true,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: const Icon(Icons.menu),
//             onPressed: () => Scaffold.of(context).openDrawer(),
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.person_2_outlined),
//             onPressed: () => controller.onTabChange(2),
//           ),
//         ],
//       ),
//
//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//
//             // ── Static Content ──────────────────────────────
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.all(18),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: height * 0.02),
//
//                     // ── Hero Heading ────────────────────────
//                     Text.rich(
//                       TextSpan(
//                         children: [
//                           TextSpan(
//                             text: "What's in your ",
//                             style: GoogleFonts.plusJakartaSans(
//                               height: 0.8,
//                               fontSize: width * 0.1,
//                               fontWeight: FontWeight.w700,
//                               color: Colors.black,
//                             ),
//                           ),
//                           TextSpan(
//                             text: "Kitchen?",
//                             style: GoogleFonts.plusJakartaSans(
//                               fontSize: width * 0.1,
//                               fontWeight: FontWeight.w500,
//                               fontStyle: FontStyle.italic,
//                               color: AppColors.primary,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(height: 15),
//
//                     // ── Search Box ──────────────────────────
//                     Container(
//                       decoration: BoxDecoration(
//                         color: AppColors.whiteColor,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 12,
//                         ),
//                         child: Column(
//                           children: [
//                             HomeTextfield(
//                               controller: ingredientController,
//                               hintText:
//                               "Enter ingredients e.g: Tomato, Chicken",
//                               prefixIcon: Icons.storefront_outlined,
//                             ),
//
//                             SizedBox(height: height * 0.02),
//
//                             // ── Find Recipe Button ──────────
//                             Obx(() => RoundButton(
//                               title: vm.isLoading.value
//                                   ? "Finding Recipes..."
//                                   : "Find Recipe",
//                               buttonColor: AppColors.primary,
//                               loading: vm.isLoading.value,
//                               width: double.infinity,
//                               height: 65,
//                               onPress: () {
//                                 final text =
//                                 ingredientController.text.trim();
//
//                                 if (text.isEmpty) {
//                                   Get.snackbar(
//                                     "Oops!",
//                                     "Please enter at least one ingredient.",
//                                     snackPosition: SnackPosition.BOTTOM,
//                                     backgroundColor:
//                                     Colors.red.withOpacity(0.8),
//                                     colorText: Colors.white,
//                                   );
//                                   return;
//                                 }
//
//                                 final ingredients = text
//                                     .split(',')
//                                     .map((e) => e.trim())
//                                     .where((e) => e.isNotEmpty)
//                                     .toList();
//
//                                 vm.fetchRecipes(ingredients);
//                               },
//                             )),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: height * 0.02),
//
//                     // ── Quick Suggestions ───────────────────
//                     Text(
//                       "QUICK SUGGESTIONS",
//                       style: GoogleFonts.plusJakartaSans(
//                         color: AppColors.greyColor,
//                         fontWeight: FontWeight.w700,
//                         fontSize: AppFontSizes.small(width),
//                       ),
//                     ),
//
//                     SizedBox(height: height * 0.01),
//
//                     Wrap(
//                       spacing: width * 0.02,
//                       runSpacing: width * 0.02,
//                       children: suggestions
//                           .map(
//                             (suggestion) => GestureDetector(
//                           onTap: () {
//                             ingredientController.text = suggestion;
//                           },
//                           child: ingredientChip(suggestion),
//                         ),
//                       )
//                           .toList(),
//                     ),
//
//                     SizedBox(height: height * 0.02),
//
//                     // ── Section Title (dynamic) ─────────────
//                     Obx(() {
//                       // Show error
//                       if (vm.errorMessage.value.isNotEmpty) {
//                         return Row(
//                           children: [
//                             const Icon(
//                               Icons.error_outline,
//                               color: Colors.red,
//                               size: 20,
//                             ),
//                             const SizedBox(width: 8),
//                             Expanded(
//                               child: Text(
//                                 vm.errorMessage.value,
//                                 style: GoogleFonts.plusJakartaSans(
//                                   color: Colors.red,
//                                   fontSize: width * 0.038,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       }
//
//                       // Show loading spinner
//                       if (vm.isLoading.value) {
//                         return Column(
//                           children: [
//                             SizedBox(height: height * 0.04),
//                             Center(
//                               child: CircularProgressIndicator(
//                                 color: AppColors.primary,
//                               ),
//                             ),
//                             SizedBox(height: height * 0.02),
//                             Center(
//                               child: Text(
//                                 "Finding the best recipes for you...",
//                                 style: GoogleFonts.plusJakartaSans(
//                                   color: AppColors.greyColor,
//                                   fontSize: width * 0.038,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: height * 0.02),
//                           ],
//                         );
//                       }
//
//                       // Show section title
//                       return Text(
//                         vm.recipes.isEmpty
//                             ? "Seasonal Recommendations"
//                             : "Matching Recipes (${vm.recipes.length})",
//                         style: GoogleFonts.plusJakartaSans(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w700,
//                           fontSize: width * 0.055,
//                         ),
//                       );
//                     }),
//                   ],
//                 ),
//               ),
//             ),
//
//             // ── Recipe List ─────────────────────────────────
//             Obx(() {
//               if (vm.isLoading.value || vm.recipes.isEmpty) {
//                 return const SliverToBoxAdapter(child: SizedBox.shrink());
//               }
//
//               return SliverPadding(
//                 padding: const EdgeInsets.symmetric(horizontal: 18),
//                 sliver: SliverList.builder(
//                   itemCount: vm.recipes.length,
//                   itemBuilder: (context, index) {
//                     final recipe = vm.recipes[index];
//
//                     return Obx(() {
//                       final isFav = vm.favouriteList
//                           .any((r) => r.title == recipe.title);
//
//                       return RecipeCard(
//                         image: recipe.imageUrl,
//                         title: recipe.title,
//                         description: recipe.description,
//                         time: recipe.cookingTime,
//                         category: recipe.category,
//                         tags: recipe.tags,
//                         isFav: isFav,
//                         onBookmarkTap: () => vm.toggleFavorite(recipe),
//                         onTap: () => Get.to(
//                               () => RecipeDetailView(recipe: recipe),
//                         ),
//                       );
//                     });
//                   },
//                 ),
//               );
//             }),
//
//             // ── Bottom Padding ──────────────────────────────
//             const SliverToBoxAdapter(child: SizedBox(height: 24)),
//           ],
//         ),
//       ),
//     );
//   }
// }