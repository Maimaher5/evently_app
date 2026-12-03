import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:flutter/material.dart';

class CustomDateTimeWidget extends StatelessWidget {
  final IconData icon ;
  final String eventDateOrTime;
  final String chooseDateOrTime;
  final VoidCallback onPressed ;
  const CustomDateTimeWidget({super.key,
    required this.icon , required this.eventDateOrTime ,
    required this.onPressed ,required this.chooseDateOrTime });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSize.getWidth(context)*.04,
      children: [
        Icon(icon, color: Theme.of(context).primaryColor,
        size:25 ,),
        Text(eventDateOrTime ,style: Theme.of(context).textTheme.headlineMedium,),
        Spacer(),
        TextButton(
            onPressed: onPressed,
            child:Text(chooseDateOrTime , style:Theme.of(context).textTheme.titleLarge?.copyWith(
              decorationColor: Theme.of(context).primaryColor,
              decoration: TextDecoration.underline,
              decorationThickness: 2,
            ) ,) )
      ],
    );
  }
}
