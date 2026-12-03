import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback onPressed ;
  final Widget child;
  final double? radius;
  final double? verticalPaddind;
  final Color? borderColor;
  final Color? backgroundColor;
  const CustomElevatedButton({super.key ,
  required this.onPressed ,required this.child,
    this.radius ,this.borderColor , this.backgroundColor,
    this.verticalPaddind
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed:onPressed ,
        style:ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius?? 18),
            side: BorderSide(
              color:borderColor ??AppColors.transparentColor ,
              width:2
            )
          ),
          backgroundColor: backgroundColor?? Theme.of(context).primaryColor,
          padding:EdgeInsets.symmetric(
            vertical:verticalPaddind ??8 ,
          ) ,
    ) ,
        child:child,

    );
  }
}
