import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/providers/app_language_provider.dart';
import 'package:evantly_app/providers/app_theme_provider.dart';
import 'package:evantly_app/ui/screens/homeScreen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

import '../../../core/utiles/app_style.dart';
import '../login_screens/login_screen.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => OnBoardingPageState();
}

class OnBoardingPageState extends State<OnBoardingPage> {
  final introKey = GlobalKey<IntroductionScreenState>();
  int currentPage = 0;

  void _onIntroEnd(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  Widget _buildImage(String number, [double width = 350]) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Image.asset(
      'assets/images/image$number${isDark ? '_dark' : ''}.png',
      width: width,
      fit: BoxFit.contain,
    );
  }

  Widget _buildDots(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final isSelected = currentPage == index;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isSelected ? 22 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: isSelected
                ? theme.colorScheme.primary
                : theme.disabledColor,
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  Widget _buildPageContent({
    required ThemeData theme,
    required String title,
    required String description,
    required Widget dots,
    Widget? extraContent,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        dots,
        const SizedBox(height: 20),
        Text(
          title,
          style: theme.brightness == Brightness.dark
        ? AppStyles.semi20White
          : AppStyles.semi20Black,
          textAlign: TextAlign.start,
        ),
        const SizedBox(height: 12),
        Text(
          description,
          style: theme.brightness == Brightness.dark
              ? AppStyles.regular16WhiteDarkColor
              : AppStyles.regular16Grey,
          textAlign: TextAlign.start,
        ),
        if (extraContent != null) ...[
          const SizedBox(height: 24),
          extraContent,
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final languageProvider = context.watch<AppLanProvider>();
    final themeProvider = context.watch<AppThemeProvider>();

    final pageDecoration = PageDecoration(
      titleTextStyle: theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
      bodyTextStyle: theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.onSurface,
      ),
      bodyPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      pageColor: theme.scaffoldBackgroundColor,
      imagePadding: const EdgeInsets.only(top: 90),
      safeArea: 100,
    );
    final preferenceControls = Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              localizations.language,
              style: theme.textTheme.titleMedium,
            ),
            AnimatedToggleSwitch<String>.size(
              current: languageProvider.appLanguage,
              values: const ['ar', 'en'],
              indicatorSize: const Size.fromWidth(65),
              height: 44,
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              onChanged: (language) {
                context.read<AppLanProvider>().changeLanguage(language);
              },
              iconBuilder: (language) {
                return Center(
                  child: Text(
                    language == 'ar'
                        ? localizations.arabic
                        : localizations.english,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
              style: ToggleStyle(
                indicatorColor: Theme.of(context).primaryColor,
                backgroundColor: theme.cardColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              localizations.theme,
              style: theme.textTheme.titleMedium,
            ),
            AnimatedToggleSwitch<ThemeMode>.size(
              current: themeProvider.appTheme,
              values: const [ThemeMode.light, ThemeMode.dark],
              indicatorSize: const Size.fromWidth(50),
              height: 44,
              onChanged: (newTheme) {
                context.read<AppThemeProvider>().changeThemeMode(newTheme);
              },
              iconBuilder: (mode) {
                return Icon(
                  mode == ThemeMode.light
                      ? Icons.light_mode
                      : Icons.dark_mode,
                  color: Theme.of(context).primaryColorLight,
                );
              },
              style: ToggleStyle(
                indicatorColor:Theme.of(context).primaryColor,
                backgroundColor: theme.cardColor,
              ),
            ),
          ],
        ),
      ],
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: theme.scaffoldBackgroundColor,
      globalHeader: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: [
                _buildImage('0', 100),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => _onIntroEnd(context),
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).primaryColor,
                      textStyle: theme.textTheme.labelLarge,
                    ),
                    child: Text(localizations.skip),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      allowImplicitScrolling: true,
      rtl: isArabic,
      isProgress: false,
      onChange: (index) {
        setState(() {
          currentPage = index;
        });
      },
      pages: [
        PageViewModel(
          title: '',
          image: _buildImage('1'),
          bodyWidget: _buildPageContent(
            theme: theme,
            title: localizations.personalize_your_experience,
            description: localizations.personalize_your_experience_description,
            dots: _buildDots(theme),
            extraContent: preferenceControls,
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: '',
          image: _buildImage('2'),
          bodyWidget: _buildPageContent(
            theme: theme,
            title: localizations.find_events_that_inspire_you,
            description: localizations.find_events_that_inspire_you_description,
            dots: _buildDots(theme),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: '',
          image: _buildImage('3'),
          bodyWidget: _buildPageContent(
            theme: theme,
            title: localizations.effortless_event_planning,
            description: localizations.effortless_event_planning_description,
            dots: _buildDots(theme),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: '',
          image: _buildImage('4'),
          bodyWidget: _buildPageContent(
            theme: theme,
            title: localizations.connect_with_friends_and_share_moments,
            description:
            localizations.connect_with_friends_and_share_moments_description,
            dots: _buildDots(theme),
          ),
          decoration: pageDecoration,
        ),
      ],
      onDone: () => _onIntroEnd(context),
      showSkipButton: false,
      showBackButton: false,
      showNextButton: true,
      showDoneButton: true,
      overrideNext: (context, onPressed) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => onPressed?.call(),
            style: ElevatedButton.styleFrom(
              backgroundColor:  Theme.of(context).primaryColor,
              foregroundColor: theme.colorScheme.onPrimary,
              textStyle: theme.textTheme.labelLarge,
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(localizations.next ,),
          ),
        );
      },
      overrideDone: (context, onPressed) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => onPressed?.call(),
            style: ElevatedButton.styleFrom(
              backgroundColor:  Theme.of(context).primaryColor,
              foregroundColor: theme.colorScheme.onPrimary,
              textStyle: theme.textTheme.labelLarge,
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(localizations.lets_start),
          ),
        );
      },
      skipOrBackFlex: 0,
      dotsFlex: 0,
      nextFlex: 1,
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: EdgeInsets.zero,
      controlsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    );
  }
}