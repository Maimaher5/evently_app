import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/providers/home_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/event.dart';
import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../../../providers/user_provider.dart';
import '../favorite/event_item.dart';
import '../profile/widgets/events.dart';
import 'event_list_section.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late AppThemeProvider themeProvider;
  late AppLanProvider languageProvider;
  late UserProvider userProvider;
  @override
  Widget build(BuildContext context) {
     languageProvider = Provider.of<AppLanProvider>(context);
     themeProvider = Provider.of<AppThemeProvider>(context);
     userProvider = Provider.of<UserProvider>(context);

     return ChangeNotifierProvider(
       create: (context) => HomeProvider(),
       builder: (context, child) {
         return Column(
           spacing: AppSize.getHeight(context) * .02,
           children: [
             _builtHeaderSection(),
             Events(),
             EventListSection(),

           ],
         );
       },
     );
  }

  Widget _builtHeaderSection(){
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.welcome_back ,
                style: Theme.of(context).textTheme.bodyLarge),
            Text(userProvider.currentUser?.name ?? '' ,
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        Spacer(),
        Icon(themeProvider.appTheme.isDark?Icons.dark_mode_outlined: Icons.sunny, size: 30,
          color: Theme.of(context).primaryColor,),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: AppSize.getWidth(context)*.02,
              vertical: AppSize.getHeight(context)*.007
          ),
          margin:EdgeInsetsDirectional.only(
            start: AppSize.getWidth(context)*.02,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).primaryColor,
          ),
          child: Text(languageProvider.appLanguage.toUpperCase(),
            style:AppStyles.semi20White.copyWith(
                fontSize: 14
            ),),
        ),
        // EventListSection(),
      ],
    );

  }

}
