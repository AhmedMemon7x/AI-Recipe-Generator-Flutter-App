
import 'dart:io';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../res/colors/app_colors.dart';

class ProfileViewModel extends GetxController{

  final picker=ImagePicker();
  XFile? _image;
  XFile? get image => _image;

  void onInit() {
    super.onInit();
    loadSavedImage(); // Load saved image on startup
  }

  Future<void> loadSavedImage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedPath = prefs.getString('profile_image_path');
    if (savedPath != null && File(savedPath).existsSync()) {
      _image = XFile(savedPath);
      update();
    }
  }
  Future<void> _saveImagePath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image_path', path);
  }
  Future<void> clearSavedImage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('profile_image_path');
    _image = null;
    update();
  }
  Future pickGalleryImage(BuildContext context)async{
    final pickedFile =await picker.pickImage(source: ImageSource.gallery,imageQuality: 100);
    if(pickedFile!=null){
      _image =XFile(pickedFile.path);
      await _saveImagePath(pickedFile.path); // Persist path
      update();
    }
  }

  Future pickCameraImage(BuildContext context)async{
    final pickedFile =await picker.pickImage(source: ImageSource.camera,imageQuality: 100);
    if(pickedFile!=null){
      _image =XFile(pickedFile.path);
      await _saveImagePath(pickedFile.path); // Persist path
      update();
    }
  }
  void pickImage(context){
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            "Select Image",
            style: TextStyle(
              color: AppColors.neutral,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _button(
                icon: Icons.camera_alt,
                text: "Camera",
                onTap: () {
                  pickCameraImage(context);
                  Navigator.pop(context);
                  print("dd");
                },
              ),
              const SizedBox(height: 12),
              _button(
                icon: Icons.photo_library,
                text: "Gallery",
                onTap: () {
                  pickGalleryImage(context);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void uploadImage(BuildContext context){

  }

  static Widget _button({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.lightGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.neutral,
              ),
            ),
          ],
        ),
      ),
    );
  }

}