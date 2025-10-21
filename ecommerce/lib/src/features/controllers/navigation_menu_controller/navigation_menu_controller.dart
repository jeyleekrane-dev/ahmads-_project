import 'package:ecommerce/src/features/screens/home/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class NavigationMenuController extends GetxController{
  //added the observed objects............................
  final Rx<int> selectedIndex = 0.obs;
  //this methods calls the screen to the body of my code.........
  final screenDisplayed =[
    const Home(),
    Container(color: Colors.orange,),
    Container(color: Colors.blue,),
    Container(color: Colors.green,),
  ];

}