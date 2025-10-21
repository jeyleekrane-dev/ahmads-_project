import 'package:flutter/material.dart';

class JTextTheme {
  JTextTheme._();

  static TextTheme lightTextTheme = TextTheme(

    headlineLarge: TextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 32.0,color: Colors.black),
    headlineMedium: TextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 24.0,color: Colors.black),
    headlineSmall: TextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 10.0,color: Colors.black),


    titleLarge: TextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 16.0,color: Colors.black),
    titleMedium: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 16.0,color: Colors.black),
    titleSmall: TextStyle().copyWith(fontWeight: FontWeight.w400, fontSize: 16.0,color: Colors.black),


    bodyLarge: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 14.0,color: Colors.black),
    bodyMedium: TextStyle().copyWith(fontWeight: FontWeight.normal, fontSize: 14.0,color: Colors.black),
    bodySmall: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 14.0,color: Colors.black),

    labelLarge: TextStyle().copyWith(fontWeight: FontWeight.normal, fontSize: 12.0,color: Colors.black),
    labelMedium: TextStyle().copyWith(fontWeight: FontWeight.normal, fontSize: 12.0,color: Colors.black),

  );

  static TextTheme darkTextTheme =TextTheme(

    headlineLarge: TextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 32.0,color: Colors.white),
    headlineMedium: TextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 24.0,color: Colors.white),
    headlineSmall: TextStyle().copyWith(fontWeight: FontWeight.bold, fontSize: 10.0,color: Colors.white),

    titleLarge: TextStyle().copyWith(fontWeight: FontWeight.w600, fontSize: 16.0,color: Colors.white),
    titleMedium: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 16.0,color: Colors.white),
    titleSmall: TextStyle().copyWith(fontWeight: FontWeight.w400, fontSize: 16.0,color: Colors.white),


    bodyLarge: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 14.0,color: Colors.white),
    bodyMedium: TextStyle().copyWith(fontWeight: FontWeight.normal, fontSize: 14.0,color: Colors.white),
    bodySmall: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 14.0,color: Colors.white),

    labelLarge: TextStyle().copyWith(fontWeight: FontWeight.w500, fontSize: 12.0,color: Colors.white),
    labelMedium: TextStyle().copyWith(fontWeight: FontWeight.normal, fontSize: 12.0,color: Colors.white),
  );
}