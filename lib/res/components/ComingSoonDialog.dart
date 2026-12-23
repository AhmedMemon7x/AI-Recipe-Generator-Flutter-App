import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gourmet_ai/res/colors/app_colors.dart';

class ComingSoonDialog {
  ComingSoonDialog._();

  static void show({
    String title       = "We're working on it",
    String message     = "This feature is under development and will be available in a future update. Stay tuned!",
    String buttonLabel = "Got it",
    IconData icon      = Icons.build_outlined,
  }) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: _ComingSoonDialogContent(
          title:       title,
          message:     message,
          buttonLabel: buttonLabel,
          icon:        icon,
        ),
      ),
      barrierDismissible: true,
    );
  }
}

class _ComingSoonDialogContent extends StatelessWidget {
  final String   title;
  final String   message;
  final String   buttonLabel;
  final IconData icon;

  const _ComingSoonDialogContent({
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:        Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // ── Badge ──────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color:        AppColors.secondary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.secondary.withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome_rounded,
                    size: 13, color: AppColors.secondary),
                const SizedBox(width: 5),
                Text(
                  "Coming soon",
                  style: GoogleFonts.plusJakartaSans(
                    fontSize:   12,
                    fontWeight: FontWeight.w600,
                    color:      AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── Icon ring ──────────────────────────────
          Container(
            width:  68,
            height: 68,
            decoration: BoxDecoration(
              color:  AppColors.secondary.withOpacity(0.1),
              shape:  BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: AppColors.secondary),
          ),

          const SizedBox(height: 16),

          // ── Title ──────────────────────────────────
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize:   18,
              fontWeight: FontWeight.w600,
              color:      Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          // ── Message ────────────────────────────────
          Text(
            message,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize:   14,
              fontWeight: FontWeight.w400,
              color:      Colors.grey.shade600,
              height:     1.6,
            ),
          ),

          const SizedBox(height: 24),

          const Divider(height: 1),

          const SizedBox(height: 16),

          // ── Got it button ──────────────────────────
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                foregroundColor: Colors.white,
                padding:         const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: Text(
                buttonLabel,
                style: GoogleFonts.plusJakartaSans(
                  fontSize:   15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}