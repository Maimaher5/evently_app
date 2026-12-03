import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier{
   ThemeMode appTheme = ThemeMode.dark;

   void changeThemeMode (ThemeMode newTheme){
     if(appTheme == newTheme){
       return;
     }
     else{
       appTheme = newTheme ;
       notifyListeners();
     }
   }
}