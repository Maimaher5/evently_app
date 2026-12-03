import 'package:easy_localization/easy_localization.dart';
import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/core/utiles/app_style.dart';
import 'package:evantly_app/core/utiles/app_theme.dart';
import 'package:evantly_app/firebase_utils.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/model/event.dart';
import 'package:evantly_app/ui/screens/add_events/widget/custom_date_time_widget.dart';
import 'package:evantly_app/ui/screens/profile/widgets/category_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/custom_elevated_button.dart';
import '../../../common/custom_textField.dart';
import '../../../common/dialog_utiles.dart';
import '../../../core/utiles/app_sizes.dart';
import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../home/categoryClass.dart';

class AddEventScreen extends StatefulWidget {
   AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  late AppThemeProvider themeProvider;
  late AppLanProvider languageProvider;
  var formKey = GlobalKey<FormState>();
   List<CategoryClass> categoriesList = CategoryClass.getCategories();
   int selectedIndex = 0 ;
   DateTime? selectedDate ;
   String formatDate = '' ;
  TimeOfDay? selectedTime ;
  String formatTime = '' ;
  String title = '' ;
  String description = '' ;


  @override
  Widget build(BuildContext context) {
    var local = AppLocalizations.of(context) ;
    languageProvider = Provider.of<AppLanProvider>(context);
    themeProvider = Provider.of<AppThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.add_event , style:Theme.of(context).textTheme.titleSmall,
           // local!.add_event
        ),
        iconTheme: IconThemeData(

        ),
        leading: Container(
          margin: EdgeInsetsDirectional.only(
            start: AppSize.getWidth(context) * .04,
            top:AppSize.getHeight(context) * .01 ,
            bottom: AppSize.getHeight(context) * .01,
          ),
          child: IconButton(
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).highlightColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: Theme.of(context).dividerColor,
              width: 2))
            ),
              onPressed:() {
                Navigator.pop(context);
              },
              icon:Icon(Icons.arrow_back_ios_outlined,
                color: themeProvider.appTheme.isDark?AppColors.whiteColor:
                AppColors.mainLightColor,) ),

        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: AppSize.getHeight(context) * .01,
              horizontal: AppSize.getWidth(context) * .04
          ),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSize.getHeight(context) * .02 ,
              children: [
                Container(
                  height: AppSize.getHeight(context) * .25 ,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: BoxBorder.all(
                      width: 2,
                      color: Theme.of(context).dividerColor
                    ),
                    image: DecorationImage(
                      fit: BoxFit.fill,
                        image: AssetImage(categoriesList[selectedIndex].
                        getCategoryImage(themeProvider.appTheme.isDark)))
                  ),
                ),
                SizedBox(
                  height: AppSize.getHeight(context) * .05 ,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: (){
                            selectedIndex= index ;
                            setState(() {

                            });
                          },
                          child: CategoryItem(
                              isSelected:selectedIndex == index,
                              CategoryClass:  categoriesList[index]),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(
                          width:  AppSize.getWidth(context) * .02,
                        );
                      } ,
                      itemCount:categoriesList.length
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.title ,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                CustomTextField(
                  hintText:
                  AppLocalizations.of(context)!.event_title ,
                  hintStyle:Theme.of(context).textTheme.bodyLarge ,
                  onChanged: (text) {
                    title = text ;
                  },
                  onValidator: (text) {
                    if(text == null || text.trim().isEmpty){
                      return AppLocalizations.of(context)!.enter_title;
                    }
                    return null ;
                  },
                ),
                Text(
                  AppLocalizations.of(context)!.description
                  , style: Theme.of(context).textTheme.headlineMedium,
                ),
                CustomTextField(
                  hintText:
                  AppLocalizations.of(context)!.description ,
                  hintStyle:Theme.of(context).textTheme.bodyLarge ,
                  maxLines: 5,
                  onChanged: (text) {
                    description = text ;
                  },
                  onValidator: (text) {
                    if(text == null || text.trim().isEmpty){
                      return AppLocalizations.of(context)!.enter_description;
                    }
                    return null ;
                  },
                ),
                CustomDateTimeWidget(
                  onPressed: chooseDate,
                  icon: Icons.date_range_outlined ,
                  chooseDateOrTime: selectedDate == null?AppLocalizations.of(context)!.choose_date :
                  formatDate,
                  eventDateOrTime:AppLocalizations.of(context)!.choose_date,),
                CustomDateTimeWidget(
                  onPressed: chooseTime,
                  icon: Icons.timer_outlined ,
                  chooseDateOrTime: selectedTime==null ?
                  AppLocalizations.of(context)!.choose_time  : formatTime,
                  eventDateOrTime:AppLocalizations.of(context)!.choose_time,),
                CustomElevatedButton(
                  onPressed: addEvent,
                  verticalPaddind: AppSize.getHeight(context)*.01,
                  child: Text(
                    //todo local.add_event
                    AppLocalizations.of(context)!.add_event, style: AppStyles.medium18White,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate()async {
    var chooseDate = await showDatePicker(
        context: context,
        locale: Locale(languageProvider.appLanguage),
        initialDate: DateTime.now() ,
        firstDate:DateTime.now() ,
        lastDate:DateTime.now().add(Duration(days: 355)),
    );
    if (chooseDate !=null ){
      selectedDate = chooseDate ;
      formatDate = DateFormat('dd/MM/yyyy',languageProvider.appLanguage).format(selectedDate!);
      setState(() {

      });
    }
  }
  void chooseTime()async {
   var chooseTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now()
    );
   if(chooseTime != null){
     selectedTime = chooseTime ;
     formatTime = selectedTime!.format(context);
     setState(() {
       
     });
   }
  }
  void addEvent()async {
    if(formKey.currentState?.validate()==true){
      Event event = Event(
          id: categoriesList[selectedIndex].id,
          title: title, image: categoriesList[selectedIndex].imageDark,
          desc: description, eventName: categoriesList[selectedIndex]
              .getCategoryName(AppLanProvider().appLanguage),
          eventDate: selectedDate!, eventTime: formatTime);
      try{
        DialogUtils.showMessage(context: context, message: AppLocalizations.of(context)!.loading);
        var collection = FirebaseUtils.getEventCollections();
        var docs = collection.doc();
        event.eventId = docs.id;
        await docs.set(event);
      }catch(e){
        DialogUtils.showMessage(context: context, message:e.toString());
      }
      DialogUtils.hideDialog(context: context);
      Navigator.pop(context);
    }
}}
