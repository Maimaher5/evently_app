import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_images.dart';
import 'package:evantly_app/core/utiles/app_routs.dart';
import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/firebase_utils.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/custom_elevated_button.dart';
import '../../../common/custom_textField.dart';
import '../../../common/dialog_utiles.dart';
import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../../../providers/user_provider.dart';
import '../register_screen/register_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSize.getHeight(context) * .04,
              horizontal: AppSize.getWidth(context) * .02,
            ),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    themeProvider.appTheme == ThemeMode.light
                        ? AppImages.evently
                        : AppImages.evently_dark,
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  Text(
                    AppLocalizations.of(context)!.login_to_your_account,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!
                        .please_enter_a_valid_email,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: AppColors.lightGreyColor,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                    onValidator: (text) {
                      if(text== null || text.trim().isEmpty){
                        return AppLocalizations.of(context)!.enter_your_email;
                      }
                      final bool emailValid = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      ).hasMatch(text);
                      if(!emailValid){
                        return AppLocalizations.of(context)!.please_enter_a_valid_email;
                      }
                      return null ;
                    },
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!
                        .please_enter_a_valid_password,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.lightGreyColor,
                    ),
                    suffixIcon: Icon(
                      Icons.visibility_off_sharp,
                      color: AppColors.lightGreyColor,
                    ),
                    obscureText: true,
                    keyboardType: TextInputType.emailAddress,
                    controller: passwordController,
                    onValidator: (text) {
                      if(text== null || text.trim().isEmpty){
                        return AppLocalizations.of(context)!.enter_your_password;
                      }
                      if(text.length<7){
                        return AppLocalizations.of(context)!.please_enter_a_valid_password;
                      }
                      return null ;
                    },
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: (){},
                        child:Text(AppLocalizations.of(context)!.forgot_password,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: Theme.of(context).primaryColor,
                          ),
                        ) ,
                      )
                    ],
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .04),
                  CustomElevatedButton(
                    onPressed:(){
                      //todo
                      login();
                    } ,
                    child: Text(AppLocalizations.of(context)!.login,
                    style: AppStyles.medium18White,) ,),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppLocalizations.of(context)!.dont_have_an_account,
                      style: Theme.of(context).textTheme.bodyLarge,),
                      TextButton(
                        onPressed: (){
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => RegisterScreen(),
                            ),
                          );
                        },
                        child:Text(AppLocalizations.of(context)!.sign_up,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: Theme.of(context).primaryColor,
                          ),
                        ) ,
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          // color: theme.dividerColor,
                          thickness: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          AppLocalizations.of(context)!.or,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 1,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  CustomElevatedButton(
                    onPressed:(){

                    } ,
                      backgroundColor: AppColors.transparentColor,
                      borderColor: Theme.of(context).primaryColor,
                    radius: 16,
                    verticalPaddind: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 18,
                      children: [
                        Image.asset(AppImages.google_logo),
                        Text(AppLocalizations.of(context)!.sign_up_with_google,
                          style: AppStyles.medium16MainColor,),
                      ],
                    ) ,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void login() async{
    if(formKey.currentState?.validate()==true){
      try {
        DialogUtils.showLoading(context: context, loadingMessage:AppLocalizations.of(context)!.loading);
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );
        var user = await FirebaseUtils.getUserFromFireStore(credential.user?.uid??'');
        if(user == null){
          return ;
        }
        var userProvider = Provider.of<UserProvider>(context,listen: false);
        userProvider.UpdatedUsre(user);
        DialogUtils.hideDialog(context: context);
        DialogUtils.showMessage(context: context,
          message: AppLocalizations.of(context)!.login_successfully,
        tittle: AppLocalizations.of(context)!.success,
          posActionName: AppLocalizations.of(context)!.ok,
          onPosAction: () {
            Navigator.of(context).pushReplacementNamed(AppRouts.homeRouteName);
          },
        );

      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          DialogUtils.hideDialog(context: context);
          DialogUtils.showMessage(context: context,
            message: AppLocalizations.of(context)!.incorrect_email_or_password,
            tittle: AppLocalizations.of(context)!.error,
            posActionName:AppLocalizations.of(context)!.ok,);
        }
        else if (e.code == AppLocalizations.of(context)!.no_internet_connection) {
          DialogUtils.hideDialog(context: context);
          DialogUtils.showMessage(context: context,
            message: AppLocalizations.of(context)!.no_internet_connection,
            tittle: AppLocalizations.of(context)!.error,
            posActionName: AppLocalizations.of(context)!.ok,);
        }
        else {
          DialogUtils.hideDialog(context: context);
          DialogUtils.showMessage(
            context: context,
            message: e.code,
            tittle: AppLocalizations.of(context)!.error,
            posActionName:AppLocalizations.of(context)!.ok,
          );
        }
      }
      catch (e) {
        DialogUtils.hideDialog(context: context);
        DialogUtils.showMessage(context: context, message: e.toString(),
    tittle: AppLocalizations.of(context)!.error,
    posActionName: AppLocalizations.of(context)!.ok,
    );
      }

    }
  }
}
