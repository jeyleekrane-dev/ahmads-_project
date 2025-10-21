import 'package:flutter/material.dart';

class JCheckedBox{
  JCheckedBox._();
  static CheckboxThemeData lightCheckBOxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4),),
    checkColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected))
      {
        return Colors.white;
      } else{
        return Colors.black;
      }

    },),
    fillColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected))
      {
        return Colors.blue;
      } else{
        return Colors.transparent;
      }
    },)
  );


  static CheckboxThemeData darkCheckBOxTheme = CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4),),
      checkColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected))
        {
          return Colors.white;
        } else{
          return Colors.black;
        }

      },),
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected))
        {
          return Colors.blue;
        } else{
          return Colors.transparent;
        }
      },)
  );
}