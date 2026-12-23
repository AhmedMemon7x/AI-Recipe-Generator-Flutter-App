  import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class SavedDishesViewModel extends GetxController{
  RxBool isSaved=false.obs;

  void setIsSaved(bool status){
    if(status!=false){
      isSaved.value=false;
    }
    else {
      isSaved.value=true;
    }
  }
}