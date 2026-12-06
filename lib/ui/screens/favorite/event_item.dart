import 'package:easy_localization/easy_localization.dart';
import 'package:evantly_app/core/utiles/app_images.dart';
import 'package:evantly_app/core/utiles/app_sizes.dart';
import 'package:evantly_app/firebase_utils.dart';
import 'package:evantly_app/providers/user_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../model/event.dart';
import '../../../providers/app_theme_provider.dart';

class EventItem extends StatelessWidget {
  Event event ;
   EventItem({super.key , required this.event});
  late UserProvider userProvider ;
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
   // bool isFav = event.usersFav.contains(userProvider.currentUser!.id);
   // final date = DateTime;
    final userId = userProvider.currentUser?.id;
    final isFav = userId != null && event.usersFav.contains(userId);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
            color: Theme.of(context).primaryColor,
        width: 2),
        image: DecorationImage(image:AssetImage(
          event.image,
          // themeProvider.appTheme.isDark ?
          // AppImages.birthDayImageDark : AppImages.birthDayImageLight,
        ), fit: BoxFit.fill
        ),
      ),
      height: AppSize.getHeight(context)*.25,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            margin: EdgeInsets.symmetric(
              horizontal:AppSize.getWidth(context)*.02 ,
              vertical: AppSize.getHeight(context)*.01
            ),
            padding: EdgeInsets.symmetric(
                horizontal:AppSize.getWidth(context)*.02 ,
                vertical: AppSize.getHeight(context)*.01
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme
                  .of(context)
                  .highlightColor,
              border: Border.all(
                color: Theme
                    .of(context)
                    .dividerColor,
              ),
            ),
            child: Text(
              DateFormat('dd/MMM').format(event.eventDate),
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyMedium,
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(
                horizontal: AppSize.getWidth(context) * .02,
                vertical: AppSize.getHeight(context)*.01
            ),
            padding: EdgeInsets.symmetric(
                horizontal:AppSize.getWidth(context)*.02 ,
              //  vertical: AppSize.getHeight(context)*.01
            ),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).highlightColor,
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(event.title,
                    style: Theme.of(context).textTheme.bodySmall,),
                ),
                Text(event.usersFav.length.toString()),
                IconButton(
                    onPressed: (){
                      toggleFav(event);
                    },
                    icon: Icon(isFav ? Icons.favorite : Icons.favorite_border , size: 25,
                      color: Theme.of(context).primaryColor,))
              ],
            ),
          ),
        ],
      ),
    );
  }
  void toggleFav(Event event)async{
    var collection = FirebaseUtils.getEventCollections();
    final userId = userProvider.currentUser?.id;
    if (userId == null) return;
    if(event.usersFav.contains(userId)){
      event.usersFav.remove(userId);
    }else{
      event.usersFav.add(userId);
    }
    await collection.doc(event.eventId).update(event.toJson());
  }
}
