import 'package:flutter/material.dart';

import '../../utils/utils.dart';
import '../colors/app_colors.dart';

class AppTextField extends StatelessWidget {
  final String label;
  final String hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final VoidCallback? onSuffixTap;


  const AppTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.obscureText = false,
    this.onSuffixTap,
    this.keyboardType = TextInputType.text,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: width * 0.04,
            fontWeight: FontWeight.w600,
          ),
        ),

        SizedBox(height: width * 0.02),

        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          validator: validator,
          decoration: InputDecoration(
            hintText: hintText,

            hintStyle: TextStyle(
              color: Colors.grey,
              fontSize: width * 0.035,
            ),

            prefixIcon: prefixIcon != null ? Icon(prefixIcon,color: AppColors.greyColor,) : null,

            suffixIcon: suffixIcon != null
                ? IconButton(
              icon: Icon(
                suffixIcon,
                color: AppColors.greyColor,
              ),
              onPressed: onSuffixTap,
            )
                : null,

            filled: true,
            fillColor: Colors.white,

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.blackColor,
                width: 1.5,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColors.greyColor,
                width: 1,
              ),
            ),

          ),
        ),
      ],
    );
  }
}