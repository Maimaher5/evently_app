import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_routs.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/ui/screens/favorite/favorite_tab.dart';
import 'package:evantly_app/ui/screens/home/home_tab.dart';
import 'package:evantly_app/ui/screens/profile/profile_tab.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/utiles/app_sizes.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectesIndex = 0 ;
  List<Widget> tabsList = [HomeTab(),FavoriteTab(),ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:BottomNavigationBar(
        selectedItemColor: Theme.of(context).dividerColor,
        unselectedItemColor: Colors.grey,
        currentIndex: selectesIndex,
        onTap:(index) {
          selectesIndex = index ;
          setState(() {

          });
        },
        items: [
          _buildbottomNavigationBarItem(
              selectedIcon: Icon(Icons.home_rounded),
              unSelectedIcon:  Icon(Icons.home),
              isSelected: selectesIndex==0,
              lable: AppLocalizations.of(context)!.home),
          _buildbottomNavigationBarItem(
              selectedIcon: Icon(Icons.favorite_rounded),
              unSelectedIcon:  Icon(Icons.favorite_border),
              isSelected: selectesIndex==1,
              lable: AppLocalizations.of(context)!.favorite),
          _buildbottomNavigationBarItem(
              selectedIcon: Icon(Icons.person),
              unSelectedIcon:  Icon(Icons.person_2_outlined),
              isSelected: selectesIndex==2,
              lable: AppLocalizations.of(context)!.profile),
        ],
      ) ,
      body: SafeArea(child:Padding(
        padding:EdgeInsets.symmetric(
          vertical: AppSize.getHeight(context)*.02 ,
            horizontal: AppSize.getHeight(context)*.04),
        child: tabsList[selectesIndex],
      ) ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.of(context).pushNamed(AppRouts.addEventScreen);
          },
        child: Icon(Icons.add , color: AppColors.whiteColor,size: 25,),
      ),
    );
  }

  BottomNavigationBarItem _buildbottomNavigationBarItem({
    required Widget selectedIcon,
    required Widget unSelectedIcon,
    required bool isSelected,
    required String lable,
  }) {
    return BottomNavigationBarItem(
        icon: isSelected ? selectedIcon : unSelectedIcon,
        label: lable);
  }
}
