import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../res/colors/app_colors.dart';

Widget ingredientChip(String text) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      color: AppColors.whiteColor,
      border: Border.all(width: 1,color: AppColors.grey100)
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    child: Text(
      text,
      style: GoogleFonts.plusJakartaSans(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}