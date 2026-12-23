import 'package:flutter/material.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';

class RecipeCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String time;
  final String category;
  final List<String> tags;
  final bool isFav;
  final VoidCallback onBookmarkTap;
  final VoidCallback onTap;

  const RecipeCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.time,
    required this.category,
    required this.tags,
    required this.isFav,
    required this.onBookmarkTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    bool isImage=image.trim().isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: AppColors.whiteSmokeColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE SECTION
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  child: isImage
                      ? Image.network(
                    image,
                    height: 200,
                    width: double.infinity,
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
                  )
                      : const SizedBox(
                    height: 200,
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 80,
                      ),
                    ),
                  ),
                ),
                /// TIME BADGE
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      time,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
      
                /// BOOKMARK BUTTON
                Positioned(
                  top: 12,
                  right: 12,
                  child: GestureDetector(
                    onTap: onBookmarkTap,
                    child: Container(
                      height: 36,
                      width: 36,
                      decoration: const BoxDecoration(
                        color: Colors.white70,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFav
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                        size: 18,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
      
            /// CONTENT
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// CATEGORY
                  // Row(
                  //   children: [
                  //     const Icon(
                  //       Icons.auto_awesome,
                  //       size: 12,
                  //       color: Colors.grey,
                  //     ),
                  //     const SizedBox(width: 4),
                  //     Text(
                  //       category.toUpperCase(),
                  //       style: const TextStyle(
                  //         color: Colors.orange,
                  //         fontSize: 11,
                  //         fontWeight: FontWeight.w600,
                  //         letterSpacing: 0.5,
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // const SizedBox(height: 10),
      
                  /// TITLE
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
      
                  const SizedBox(height: 10),
      
                  /// DESCRIPTION
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
      
                  const SizedBox(height: 16),
      
                  /// TAGS
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: tags.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color:AppColors.primary.withOpacity(0.1),
                          // color: const Color(0xFFF4F4F4),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}