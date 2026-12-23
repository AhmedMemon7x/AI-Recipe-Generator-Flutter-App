import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../res/colors/app_colors.dart';

class IngredientTile extends StatelessWidget {
  final String name;
  final String quantity;
  final bool checked;
  final VoidCallback? onTap;

  const IngredientTile({
    super.key,
    required this.name,
    required this.quantity,
    this.checked = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: checked ? Colors.green.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: checked ? Colors.green.shade200 : Colors.grey.shade200,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: checked
                ? Colors.green.withValues(alpha: 0.04)
                : Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start, // Aligns checkbox to the top of text block
            children: [
              /// Checkbox (Pushed slightly down to align beautifully with the first line of text)
              // Padding(
              //   padding: const EdgeInsets.only(top: 2),
              //   child: AnimatedContainer(
              //     duration: const Duration(milliseconds: 150),
              //     width: 22,
              //     height: 22,
              //     decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       border: Border.all(
              //         color: checked ? Colors.green : Colors.grey.shade400,
              //         width: 2,
              //       ),
              //       color: checked ? Colors.green : Colors.transparent,
              //     ),
              //     child: checked
              //         ? const Icon(
              //       Icons.check,
              //       size: 12,
              //       color: Colors.white,
              //     )
              //         : null
              //
              //   ),
              // ),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: checked
                    ? Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 14,
                    color: Colors.white,
                  ),
                )
                    : Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    // color: Colors.grey.shade100,
                    shape: BoxShape.circle,
                    border: Border.all(
                      // color: Colors.grey.shade300,
                      color: Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: AppColors.neutral,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              /// Text Content Block (Title + Subtitle)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Main Title: Ingredient Name
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: checked ? Colors.grey.shade500 : Colors.black87,
                        decoration: checked ? TextDecoration.lineThrough : null,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Subtitle: Quantity and Notes
                    Text(
                      quantity,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                        color: checked ? Colors.green.shade700 : Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}