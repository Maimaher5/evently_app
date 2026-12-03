import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utiles/app_sizes.dart';
import '../../../../providers/app_language_provider.dart';
import '../../../../providers/app_theme_provider.dart';

class ThemeButtonProvider extends StatefulWidget {
  const ThemeButtonProvider({super.key});

  @override
  State<ThemeButtonProvider> createState() => _ThemeButtonProviderState();
}

class _ThemeButtonProviderState extends State<ThemeButtonProvider> {
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Padding(
        padding: EdgeInsets.symmetric(
          horizontal:AppSize.getWidth(context)*.04 ,
          vertical:AppSize.getHeight(context)*.04 ,
        ),
        child:
        Column(
          children: [
            InkWell(
              onTap: () {
                themeProvider.changeThemeMode(ThemeMode.dark);
              },
              child: themeProvider.appTheme== ThemeMode.dark ?
                  _builtSelectedThemeItem(theme: AppLocalizations.of(context)!.dark)
                  :
                  _builtUnSelectedThemeItem(theme: AppLocalizations.of(context)!.dark)

    ),
            InkWell(
              onTap: () {
                themeProvider.changeThemeMode(ThemeMode.light);
              },
              child: themeProvider.appTheme == ThemeMode.light
                  ? _builtSelectedThemeItem(
                theme: AppLocalizations.of(context)!.light,
              )
                  : _builtUnSelectedThemeItem(
                theme: AppLocalizations.of(context)!.light,
              ),
            ),
          ],
        )
    );
  }
  Widget _builtSelectedThemeItem ({required String theme}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme, style: AppStyles.semi14MainLightColor,),
        Icon(Icons.check ,size: 30, color: AppColors.mainLightColor,)
      ],
    );
  }

  Widget _builtUnSelectedThemeItem ({required String theme}){
    return Text(theme, style: AppStyles.semi20Black,);
  }

}
