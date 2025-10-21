import 'package:ecommerce/src/features/screens/loginscreen/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class OnboardingScreenController extends GetxController{
  OnboardingScreenController get instance => Get.find();

  final pageController= PageController();
  Rx<int> currentPage = 0.obs;

  void pageIndicator(index) => currentPage.value=index;

  void dotIndicator(index) {
    currentPage.value=index;
    pageController.jumpTo(index);


}
  void next(){
    if(currentPage.value==2){
     Get.offAll(Loginscreen());
    }else
      {
        int page= currentPage.value+1;
        pageController.jumpToPage(page);
      }
  }
  void skip(){
    currentPage.value=2;
    pageController.jumpToPage(2);
}

}