import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/providers/home_provider.dart';
import 'package:evantly_app/ui/screens/home/categoryClass.dart';
import 'package:evantly_app/ui/screens/profile/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utiles/app_sizes.dart';

class Events extends StatefulWidget {
  Events({super.key});
  @override
  State<Events> createState() => _EventsState();
}
class _EventsState extends State<Events> {
  List<CategoryClass> categoriesList = CategoryClass.getAllCategories();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeProvider>(context);
    return DefaultTabController(
        length: categoriesList.length,
        child: TabBar(
          onTap: provider.changeTapIndex,
          isScrollable: true,
          dividerColor: AppColors.transparentColor,
          indicatorColor: AppColors.transparentColor ,
          tabAlignment:TabAlignment.start ,
          labelPadding: EdgeInsets.symmetric(
            horizontal:  AppSize.getWidth(context) * .02,
          ),
          tabs: categoriesList.map((CategoryClass){
            return CategoryItem(CategoryClass:CategoryClass ,
                isSelected: provider.tapIndex == categoriesList.indexOf(CategoryClass));
        }).toList()
        )
    );
  }
}
