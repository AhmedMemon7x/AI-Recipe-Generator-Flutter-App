import 'package:flutter/material.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';

class CustomSearchbar extends StatelessWidget {
  final String hintText;
  final IconData leading;
  final ValueChanged onChange;

  const CustomSearchbar(
      {
        super.key,
        required this.hintText,
        required this.leading,
        required this.onChange,
      });

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      hintText: hintText,
      elevation: WidgetStateProperty.all(1),
      backgroundColor: WidgetStateProperty.all(AppColors.whiteSmokeColor),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),

      ),
      leading: Icon(leading),
      onChanged: onChange,
    );
  }
}
