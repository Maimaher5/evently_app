import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  String text ;
  final Widget item;
  ProfileItem({super.key , required this.text , required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        color: Theme.of(context).highlightColor,
        border:Border.all(
            width: 2,
            color:Theme.of(context).dividerColor)
      ),
      child: ListTile(
        title:Text(text, style: Theme.of(context).textTheme.headlineMedium,),
        trailing: item,
      ),
    );
  }
}
