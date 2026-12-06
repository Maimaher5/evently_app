import 'package:evantly_app/core/utiles/app_routs.dart';
import 'package:evantly_app/core/utiles/app_theme.dart';
import 'package:evantly_app/providers/app_language_provider.dart';
import 'package:evantly_app/providers/app_theme_provider.dart';
import 'package:evantly_app/providers/user_provider.dart';
import 'package:evantly_app/ui/screens/add_events/add_event.dart';
import 'package:evantly_app/ui/screens/homeScreen.dart';
import 'package:evantly_app/ui/screens/login_screens/login_screen.dart';
import 'package:evantly_app/ui/screens/on_boarding_page/onBordingPage.dart';
import 'package:evantly_app/ui/screens/register_screen/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create:(context) => AppLanProvider(),),
          ChangeNotifierProvider(create:(context) => AppThemeProvider(),),
          ChangeNotifierProvider(create:(context) => UserProvider(),)
        ],
          child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouts.onBoardingScreen,
      routes: {
        AppRouts.homeRouteName:(context) => HomeScreen(),
        AppRouts.onBoardingScreen:(context) => OnBoardingPage(),
        AppRouts.login:(context) => LoginScreen(),
        AppRouts.register:(context) => RegisterScreen(),
        AppRouts.addEventScreen:(context) => AddEventScreen(),
      },
      locale:Locale(languageProvider.appLanguage) ,
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
      // themeMode:ThemeMode.light ,
    );
  }
}

