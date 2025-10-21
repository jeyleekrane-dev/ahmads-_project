import 'package:flutter/material.dart';

class JTextFormField {
  JTextFormField._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: Colors.grey,
    suffixIconColor: Colors.grey,
    labelStyle: TextStyle().copyWith(fontSize: 14.0, color: Colors.black),
    hintStyle: TextStyle().copyWith(fontSize: 14.0, color: Colors.black),
    errorStyle: TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle: TextStyle().copyWith(
      color: Colors.black.withValues(alpha: 0.8),
    ),
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(width: 1, color: Colors.grey),
    ),
    enabledBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.grey),
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.black12),
      borderRadius: BorderRadius.circular(14),
    ),
    errorBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.red),
      borderRadius: BorderRadius.circular(14),
    ),
    focusedErrorBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.orange),
      borderRadius: BorderRadius.circular(14),
    ),

  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: Colors.grey,
    suffixIconColor: Colors.grey,
    labelStyle: TextStyle().copyWith(fontSize: 14.0, color: Colors.white),
    hintStyle: TextStyle().copyWith(fontSize: 14.0, color: Colors.white),
    errorStyle: TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle: TextStyle().copyWith(
      color: Colors.white.withValues(alpha: 0.8),
    ),
    border: OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(width: 1, color: Colors.grey),
    ),
    enabledBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.grey),
      borderRadius: BorderRadius.circular(14),
    ),
    focusedBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.white),
      borderRadius: BorderRadius.circular(14),
    ),
    errorBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.red),
      borderRadius: BorderRadius.circular(14),
    ),
    focusedErrorBorder: OutlineInputBorder().copyWith(
      borderSide: BorderSide(width: 1, color: Colors.orange),
      borderRadius: BorderRadius.circular(14),
    ),

  );
}
