import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/view/favouriteDish_screen/widgets/searchBar.dart';
import '../../view_model/home_view_model.dart';
import '../../res/colors/app_colors.dart';
import '../recipeDetail_view/recipeDetail_view.dart';

class FavouriteDishScreen extends StatelessWidget {
  const FavouriteDishScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel vm = Get.find<HomeViewModel>();
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.tertiary,
      // appBar: AppBar(
      //   backgroundColor: AppColors.whiteColor,
      //   centerTitle: true,
      //   title: Text(
      //     "Saved Dishes",
      //     style: GoogleFonts.plusJakartaSans(
      //       color: AppColors.primary,
      //       fontWeight: FontWeight.w700,
      //     ),
      //   ),
      // ),
      body: SafeArea(
        child: Obx(() {
        
          // ✅ Empty state
          if (vm.favouriteList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bookmark_border,
                    size: 80,
                    color: AppColors.greyColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "No saved dishes yet",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: width * 0.05,
                      fontWeight: FontWeight.w600,
                      color: AppColors.greyColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Bookmark recipes to see them here",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: width * 0.035,
                      color: AppColors.greyColor,
                    ),
                  ),
                ],
              ),
            );
          }
        
          // ✅ Favourite list
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CustomSearchbar(
                    hintText: "Search saved recipes...",
                    leading: Icons.search_outlined,
                    onChange: (value) {
                      vm.updateSearch(value);
                    },
                  ),
                ),
              ),
        
              if (vm.filteredFavouriteList.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text("No matching recipes found"),
                  ),
                )
              else
              SliverPadding(
                padding: const EdgeInsets.all(18),
                sliver: SliverList.builder(
                  itemCount: vm.filteredFavouriteList.length,
                  itemBuilder: (context, index) {
                    final recipe = vm.filteredFavouriteList[index];
                    return GestureDetector(
                      onTap: (){
                        Get.to(
                                ()=> RecipeDetailView(recipe: recipe)
                        );
                      },
                      child: Card(
                        color: AppColors.whiteSmokeColor,
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// IMAGE
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(16),
                                bottomLeft: Radius.circular(16),
                              ),
                              child: Image.network(
                                recipe.imageUrl,
                                width: 150,
                                height: 210,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const SizedBox(
                                    height: 210,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 15.0),
                                      child: Center(
                                        child: Icon(
                                          Icons.image_not_supported_outlined,
                                          size: 120,
                                          color: AppColors.neutral,
                                        ),
                                      ),
                                    ),
                                  );
                                },

                              ),
                            ),
        
                            /// CONTENT
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
        
                                    /// TIME + BOOKMARK
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            // horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            recipe.cookingTime,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
        
                                        GestureDetector(
                                          onTap: () => vm.toggleFavorite(recipe),
                                          child: Icon(
                                            vm.isFavorite(recipe)
                                                ? Icons.bookmark
                                                : Icons.bookmark_border,
                                            color: AppColors.secondary,
                                          ),
                                        ),
                                      ],
                                    ),
        
                                    const SizedBox(height: 8),
        
                                    /// CATEGORY
                                    Text(
                                      recipe.category.toUpperCase(),
                                      style: GoogleFonts.plusJakartaSans(
                                        color: Colors.orange,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
        
                                    const SizedBox(height: 6),
        
                                    /// TITLE
                                    Text(
                                      recipe.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
        
                                    const SizedBox(height: 6),
        
                                    /// DESCRIPTION
                                    Text(
                                      recipe.description,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.plusJakartaSans(
                                        color: AppColors.greyColor,
                                        fontSize: 12,
                                      ),
                                    ),
        
                                    const SizedBox(height: 10),
        
                                    /// TAGS
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: 6,
                                      children: recipe.tags.map((tag) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            tag,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}