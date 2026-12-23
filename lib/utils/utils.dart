import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../res/colors/app_colors.dart';

class Utils {
  static snackBar(String title,String msg){
    Get.snackbar(
      title,
      msg,
    );
}

  static toastMessage(String message){
    Fluttertoast.showToast(
        msg: message,
        backgroundColor: AppColors.blackColor,
        gravity: ToastGravity.CENTER
    );
  }

}