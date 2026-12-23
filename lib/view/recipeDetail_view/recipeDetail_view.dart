import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/model/recipe_model/recipe_model.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';
import 'package:gourmet_ai/view/recipeDetail_view/widget/IngredientTile.dart';
import 'package:gourmet_ai/view/recipeDetail_view/widget/PreparationStepTile.dart';

import '../../view_model/home_view_model.dart';



class RecipeDetailView extends StatelessWidget {
  final dynamic recipe;
  final HomeViewModel vm = Get.find<HomeViewModel>();

  RecipeDetailView({
    super.key,
    required this.recipe
  });

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body: CustomScrollView(
        slivers: [

          /// HEADER IMAGE
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: AppColors.tertiary.withOpacity(0.9),

            leading: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: CircleAvatar(
                  backgroundColor: Colors.black45,
                  child: Obx((){
                    final isFav = vm.favouriteList.any((r) => r.title == recipe.title);

                    return IconButton(
                      onPressed: () {
                        vm.toggleFavorite(recipe);
                      },
                      icon:
                      isFav ?
                       Icon(
                        Icons.favorite,
                        color: Colors.white,
                      ) :  Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                      ),
                    );}
                  ),
                ),
              ),
            ],

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    recipe.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 200,
                        child: Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            size: 160,
                            color: AppColors.neutral,
                          ),
                        ),
                      );
                    },
                  ),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(.7),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 25,
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.schedule,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              recipe.cookingTime,
                              // "s",
                              style:  TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        Text(
                          recipe.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),

                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: recipe.tags.map<Widget>((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                tag,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                      ],
                    ),
                  )
                ],
              ),
            ),
          ),

          /// CONTENT
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  /// Description
                   Container(
                     decoration: BoxDecoration(
                       color: AppColors.whiteColor,
                       borderRadius: BorderRadius.circular(20)
                     ),
                     child: Padding(
                       padding: const EdgeInsets.all(15.0),
                       child: Column(
                         children: [
                           Row(
                             children: [
                               Icon(
                                   Icons.auto_awesome_outlined,
                                   color: AppColors.primary,
                                    size: width*0.05,
                               ),
                               SizedBox(width: width*0.01,),
                               Text(
                                "GOURMETAI INSIGHTS ",
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: width*0.03,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary
                                ),
                               ),
                             ],
                             
                           ),
                           SizedBox(height: height*0.01,),
                           Text(recipe.description,style: GoogleFonts.plusJakartaSans(
                             fontStyle: FontStyle.italic,fontSize: width*0.038
                           ),)
                         ],
                       ),
                     ),
                   ),
                  SizedBox(height: height*0.02,),
                  Container(
                    decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Ingredients",
                            style: TextStyle(
                              fontSize: width*0.07,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: height*0.01),
                          ListView.builder(
                            shrinkWrap: true, // Crucial for nested scrolling in a Column/SingleChildScrollView
                            physics: const NeverScrollableScrollPhysics(), // Disables nested scrolling conflict
                            padding: EdgeInsets.zero, // Removes default top/bottom list padding
                            itemCount: recipe.ingredients.length,
                            itemBuilder: (context, index) {
                              final ingredient = recipe.ingredients[index];
                              // final isChecked = _checkedIngredientIndices.contains(index);

                              return IngredientTile(
                                name: ingredient.name,
                                quantity: ingredient.quantity,
                                checked: false,
                                onTap: () {
                                vm.isCheck();
                                }
                                );
                                },
                          ),
                          // Column(
                          //   children: const [
                          //
                          //     IngredientTile(
                          //       name: "250g Halloumi Cheese",
                          //       quantity: "Slices",
                          //     ),
                          //     Divider(height: 1,color: AppColors.lightGreen,),
                          //
                          //   ],
                          // )

                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: height*0.02,),

                  /// Preparation
                  Container(
                    decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(20)
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Preparation Guide",
                            style: TextStyle(
                              fontSize: width*0.07,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: height*0.02),
                          ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(), // Important inside a scrolling body
                            itemCount: recipe.preparationGuide.length,
                            itemBuilder: (context, index) {
                              final step = recipe.preparationGuide[index];

                              // Check if it's the last element in the array to hide the bottom line
                              final bool isLastStep = index == recipe.preparationGuide.length - 1;

                              return PreparationStepTile(
                                stepNo: index + 1, // 1-based indexing for display (01, 02, etc.)
                                title: step.title,
                                description: step.description,
                                isLast: isLastStep,
                              );
                            },
                          ),
                          // Column(
                          //   children: const [
                          //     PreparationStepTile(
                          //       stepNo: 1,
                          //       title: "Prep the Halloumi",
                          //       description:
                          //       "Slice the halloumi into 1cm thick pieces. Pat them dry with a paper towel to ensure a crispy, golden crust during frying.",
                          //     ),
                          //
                          //     PreparationStepTile(
                          //       stepNo: 2,
                          //       title: "Char the Veggies",
                          //       description:
                          //       "Heat a large skillet over medium-high heat. Toss the tomatoes and cook until lightly charred.",
                          //     ),
                          //
                          //     PreparationStepTile(
                          //       stepNo: 3,
                          //       title: "The Golden Sear",
                          //       description:
                          //       "Fry the halloumi slices for 2-3 minutes per side until golden brown.",
                          //       isLast: true,
                          //     ),
                          //   ],
                          // )
                        ],
                      ),
                    ),
                  ),



                  ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
