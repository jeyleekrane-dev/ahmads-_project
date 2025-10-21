import 'package:ecommerce/src/features/controllers/navigation_menu_controller/navigation_menu_controller.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    //dependency injection also known as the invoking the NavigationController class
    final controller = Get.put(NavigationMenuController());
    return Scaffold(
      bottomNavigationBar:
      //now wrapped with the observer
      Obx(
        ()  => NavigationBar(
          //removing the default background color....
          backgroundColor: Colors.transparent,
          height: 80,
          //indicatorColor: Colors.transparent,


          //removing the elevation from each object....
          elevation: 3,
          //note by default the selected index is 0...
          //now u have to call the controller in other to get the .value
          selectedIndex: controller.selectedIndex.value,
          //and onDestination selected index....
          onDestinationSelected:
              (index) => controller.selectedIndex.value = index,

          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
            NavigationDestination(icon: Icon(Iconsax.shop), label: "Shop"),
            NavigationDestination(icon: Icon(Iconsax.heart), label: "WishList"),
            NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
          ],
        ),
      ),
      body: Obx(()=> controller.screenDisplayed[controller.selectedIndex.value]),
    );
  }
}
