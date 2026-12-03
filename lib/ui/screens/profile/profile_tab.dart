import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_images.dart';
import 'package:evantly_app/core/utiles/app_routs.dart';
import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/ui/screens/profile/theme/theme_button_provider.dart';
import 'package:evantly_app/ui/screens/profile/widgets/profile_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../../../providers/user_provider.dart';
import 'language/language_buttom_sheet.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var userProvider = Provider.of<UserProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(
       // horizontal:AppSize.getWidth(context)*.04 ,
        vertical:AppSize.getHeight(context)*.04 ,
      ),
      child: Column(
       // mainAxisAlignment:MainAxisAlignment.spaceEvenly ,
       // crossAxisAlignment: CrossAxisAlignment.start,
        spacing:AppSize.getHeight(context)*.02 ,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(AppImages.logoAvatar),
          ),
          Text(userProvider.currentUser!.name , style: Theme.of(context).textTheme.headlineLarge,),
          Text(userProvider.currentUser!.email , style: Theme.of(context).textTheme.bodyLarge),
          SizedBox(height:AppSize.getHeight(context)*.01,),
          ProfileItem(text:AppLocalizations.of(context)!.dark_mode,
            item: Switch(
                value: themeProvider.appTheme == ThemeMode.dark,
              //  value:themeProvider.appTheme.isDark ,
                onChanged: (value){
                  themeProvider.changeThemeMode(value?
                  ThemeMode.dark : ThemeMode.light);
            },
              activeTrackColor: Theme.of(context).primaryColor,
              activeThumbColor: AppColors.whiteColor,
              inactiveThumbColor:AppColors.whiteColor ,
            ),
          ),
          ProfileItem(text:AppLocalizations.of(context)!.language,
           item: IconButton(
               onPressed: (){
                 showLanguageButtonSheet();
               },
               icon: Icon(Icons.arrow_forward_ios_outlined,
                 size: 25,
                 color: Theme.of(context).primaryColor,) ,
           )
            ,),
          ProfileItem(text:AppLocalizations.of(context)!.logout,
              item: IconButton(
                onPressed: (){
                  Navigator.of(context).pushNamedAndRemoveUntil(AppRouts.login, (route)=> false);
                },
                icon: Icon(Icons.exit_to_app,
                  size: 25,
                  color: AppColors.redColor) ,
              )
          ),
        ],
      ),
    );
  }

  void showLanguageButtonSheet(){
    showModalBottomSheet(context: context,
      builder:(context)=> LanguageButtomSheet()
    );
  }
  void showThemeButtonSheet(){
    showModalBottomSheet(context: context,
        builder:(context)=> ThemeButtonProvider()
    );
  }
}
