//class RegisterScreen {}
import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_images.dart';
import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/firebase_utils.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/model/my_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/custom_elevated_button.dart';
import '../../../common/custom_textField.dart';
import '../../../common/dialog_utiles.dart';
import '../../../core/utiles/app_routs.dart';
import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../../../providers/user_provider.dart';
import '../login_screens/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var emailController = TextEditingController(text: 'mai@gmail.com');

  var passwordController = TextEditingController(text: '123455555');

  var rePasswordController = TextEditingController(text: '123455555');

  var nameController = TextEditingController(text: 'mai');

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
                    AppLocalizations.of(context)!.create_your_account,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!
                        .enter_your_name,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.person_2_outlined,
                      color: AppColors.lightGreyColor,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: nameController,
                    onValidator: (text) {
                      if(text== null || text.trim().isEmpty){
                        return AppLocalizations.of(context)!.enter_your_name;
                      }
                      return null ;
                    },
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
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!
                        .confirm_password,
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
                    controller: rePasswordController,
                    onValidator: (text) {
                      if(text== null || text.trim().isEmpty){
                        return AppLocalizations.of(context)!.enter_your_password;
                      }
                      if(text != passwordController.text){
                        return "Re-Password does not match password";
                       // return "AppLocalizations.of(context)!.pa";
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
                      register();
                    } ,
                    child: Text(AppLocalizations.of(context)!.sign_up,
                      style: AppStyles.medium18White,) ,),
                  SizedBox(height: AppSize.getHeight(context) * .02),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppLocalizations.of(context)!.already_have_an_account,
                        style: Theme.of(context).textTheme.bodyLarge,),
                      TextButton(
                        onPressed: (){
                          Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                              ));
                        },
                        child:Text(AppLocalizations.of(context)!.login,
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
                    //todo el lone da yat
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

  void register() async{
    if(formKey.currentState?.validate()==true){
      try {
        DialogUtils.showLoading(context: context, loadingMessage: 'loading...');
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        MyUser myUser = MyUser(
            id: credential.user?.uid ?? ''
            , name: nameController.text
            , email: emailController.text
        );
        var userProvider = Provider.of<UserProvider>(context,listen: false);
        userProvider.UpdatedUsre(myUser);
        await FirebaseUtils.addUsersInFireStore(myUser);
        DialogUtils.hideDialog(context: context);
        DialogUtils.showMessage(context: context, message: 'Register successfully',
          tittle: 'success',
          posActionName: 'Ok',
          onPosAction: () {
            Navigator.of(context).pushReplacementNamed(AppRouts.homeRouteName);
          },);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          DialogUtils.hideDialog(context: context);
          DialogUtils.showMessage(context: context, message: 'The password provided is too weak.',
            tittle: 'Error',
            posActionName: 'Ok',);
        } else if (e.code == 'email-already-in-use') {
          DialogUtils.hideDialog(context: context);
          DialogUtils.showMessage(context: context, message: 'The account already exists for that email.',
            tittle: 'Error',
            posActionName: 'Ok',);
        }
        else if (e.code == 'network-request-failed') {
          DialogUtils.hideDialog(context: context);
          DialogUtils.showMessage(context: context, message: 'No Internet Connection.',
            tittle: 'Error',
            posActionName: 'Ok',);
        }
      } catch (e) {
        DialogUtils.hideDialog(context: context);
        DialogUtils.showMessage(context: context, message:e.toString(),
          tittle: 'Error',
          posActionName: 'Ok',);
      }
    }
  }
}
