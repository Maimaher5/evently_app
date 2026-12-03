import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/ui/screens/home/categoryClass.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utiles/app_sizes.dart';
import '../../../../providers/app_language_provider.dart';

class CategoryItem extends StatelessWidget {
  final bool isSelected ;
  final CategoryClass ;
  const CategoryItem({super.key ,
  required this.isSelected , required this.CategoryClass});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanProvider>(context);
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSize.getHeight(context) * .01,
        horizontal: AppSize.getWidth(context) * .04
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color:isSelected? Theme.of(context).primaryColor:
            Theme.of(context).highlightColor,
        border: Border.all(color: isSelected? AppColors.transparentColor
            :Theme.of(context).dividerColor )
      ),
      child: Row(
        spacing: AppSize.getWidth(context) * .02,
        children: [
          Icon(CategoryClass.icon ,color: isSelected?
            AppColors.whiteColor:Theme.of(context).primaryColor ,),
          Text(CategoryClass.getCategoryName(languageProvider.appLanguage,),
          style: isSelected? AppStyles.medium14White
              :Theme.of(context).textTheme.headlineMedium,),
        ],
      ),
    );
  }
}
