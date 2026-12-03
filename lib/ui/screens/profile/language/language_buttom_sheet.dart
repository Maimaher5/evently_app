import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utiles/app_sizes.dart';
import '../../../../providers/app_language_provider.dart';

class LanguageButtomSheet extends StatefulWidget {
  const LanguageButtomSheet({super.key});

  @override
  State<LanguageButtomSheet> createState() => _LanguageButtomSheetState();
}

class _LanguageButtomSheetState extends State<LanguageButtomSheet> {
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanProvider>(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.getWidth(context) * .04,
        vertical: AppSize.getHeight(context) * .04,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () {
              languageProvider.changeLanguage("en");
            },
            child: languageProvider.appLanguage == "en"
                ? _builtSelectedLanguageItem(
              language: AppLocalizations.of(context)!.english,
            )
                : _builtUnSelectedLanguageItem(
              language: AppLocalizations.of(context)!.english,
            ),
          ),
          InkWell(
            onTap: () {
              languageProvider.changeLanguage("ar");
            },
            child: languageProvider.appLanguage == "ar"
                ? _builtSelectedLanguageItem(
              language: AppLocalizations.of(context)!.arabic,
            )
                : _builtUnSelectedLanguageItem(
              language: AppLocalizations.of(context)!.arabic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _builtSelectedLanguageItem({required String language}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(language, style: AppStyles.medium18MainDarkColor),
        Icon(
          Icons.check,
          size: 30,
          color: AppColors.mainDarkColor,
        ),
      ],
    );
  }

  Widget _builtUnSelectedLanguageItem({required String language}) {
    return Text(language, style: AppStyles.regular14Grey);
  }

}
