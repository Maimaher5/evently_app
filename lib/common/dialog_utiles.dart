// import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({required BuildContext context,
  required String loadingMessage}){
    showDialog(
      barrierDismissible: false,
        context:context ,
        builder:(context) => AlertDialog(
          content: Row(
            spacing: AppSize.getWidth(context)*.04,
            children: [
              CircularProgressIndicator(),
              Text(loadingMessage , style: AppStyles.medium16MainDarkColor,)
            ],
          ),
        ),);
  }
  static void hideDialog ({required BuildContext context}){
    Navigator.pop(context);
  }
  static void showMessage({required BuildContext context, required String message,
     String tittle = '', String? posActionName , VoidCallback? onPosAction,
    String? negActionName , VoidCallback? onNegAction}){
    List<Widget> actions = [];
    if(posActionName != null ){
      actions.add(TextButton(
          onPressed: (){
            Navigator.pop(context);
            onPosAction?.call();
          },
          child:Text(posActionName , style: AppStyles.medium16MainColor,) ));
    }
    if(negActionName != null ){
      actions.add(TextButton(
          onPressed: (){
            Navigator.pop(context);
            onNegAction?.call();
          },
          child:Text(negActionName , style: AppStyles.medium16MainColor,) ));
    }
    showDialog(context: context,
        builder:(context) => AlertDialog(
          content: Text(message ,style: AppStyles.semi14MainLightColor,),
          title: Text(tittle , style: AppStyles.medium16MainColor,),
          actions: actions ,
        ), );
  }
}