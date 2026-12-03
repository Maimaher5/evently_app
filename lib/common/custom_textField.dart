import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'custom_textField.dart';

typedef OnChanged =void Function(String)?  ;
typedef OnValidator = String? Function(String?)? ;

class CustomTextField extends StatelessWidget {
  final double radius ;
  final Color? borderColor ;
  final Color? fillColor ;
  final bool? filled ;
  final String? hintText ;
  final TextStyle? hintStyle ;
  final String? labelText ;
  final TextStyle? labelStyle ;
  final TextStyle? style ;
  final TextEditingController? controller ;
  final OnChanged onChanged;
  final bool obscureText ;
  final TextInputType? keyboardType;
  final String obscuringCharacter  ;
  final OnValidator onValidator ;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final int? maxLines;

  const CustomTextField({super.key ,
    this.radius =17 , this.borderColor,
    this.fillColor, this.filled , this.hintText , this.hintStyle,
    this.labelStyle , this.labelText , this.style,
    this.controller, this.onChanged ,this.obscureText = false,
    this.keyboardType , this.obscuringCharacter = '*' ,
    this.onValidator , this.prefixIcon ,this.suffixIcon,
    this.maxLines
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines?? 1,
      onChanged: onChanged,
      style:style ,
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType ?? TextInputType.text,
      obscuringCharacter:obscuringCharacter ,
      validator: onValidator,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        suffixIcon:suffixIcon ,
        filled:filled ,
        fillColor:fillColor ,
        enabledBorder:_outlineInputBorder(borderSideColor: Theme.of(context).dividerColor),
        focusedBorder:_outlineInputBorder(borderSideColor: Theme.of(context).dividerColor) ,
        errorBorder:_outlineInputBorder(borderSideColor: AppColors.redColor) ,
        focusedErrorBorder:_outlineInputBorder(borderSideColor: AppColors.redColor) ,
        hintStyle: hintStyle,
        hintText:hintText ,
        labelText: labelText,
        labelStyle:labelStyle ,
      ),
    );
  }
  OutlineInputBorder _outlineInputBorder({required Color borderSideColor}){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(
          color:borderColor ?? borderSideColor  ,
          width: 2,
        )
    );
  }
}
