import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evantly_app/firebase_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/dialog_utiles.dart';
import '../../../core/utiles/app_sizes.dart';
import '../../../model/event.dart';
import '../../../providers/home_provider.dart';
import '../favorite/event_item.dart';

class EventListSection extends StatefulWidget {
  EventListSection({super.key});
  @override
  State<EventListSection> createState() => _EventListSectionState();
}

class _EventListSectionState extends State<EventListSection> {
  List<Event> events = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getEvents();
  }
  Widget build(BuildContext context) {
    var provider = Provider.of<HomeProvider>(context);
    return Expanded(
        child: StreamBuilder(
            stream: getEventsStream(provider.tapIndex),
            builder:(context, snapshot) {
              if(snapshot.connectionState == ConnectionState.waiting){
                return Center(child:CircularProgressIndicator(),);
              }else if (snapshot.hasError){
                return Center(child: Text(snapshot.error.toString()),);
              }else {
                var eventsList = snapshot.data ?? [];
                if(eventsList.isEmpty){
                  return Center(child: Text('No Events Found'),);
                }
                return ListView.separated(
                  itemBuilder: (context, index) {
                    return EventItem(event: eventsList[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: AppSize.getHeight(context) * .04);
                  },
                  itemCount: eventsList.length,
                );
              }
            },
        )
    );

  }
 Future<void>getEvents()async{
    try{
      var collection =  FirebaseUtils.getEventCollections();
      var data = await collection.get();
      for(var e in data.docs){
        events.add(e.data());
      }
      setState(() {

      });
    }catch(e){
      DialogUtils.showMessage(context: context, message: e.toString());

          }
 }
 Stream<List<Event>> getEventsStream(int id ){
   var collection =  FirebaseUtils.getEventCollections();
   Stream<QuerySnapshot<Event>>? stream;
   if(id==0){
     stream=collection.snapshots();
   }
   else{
     stream = collection.where("id", isEqualTo: id).snapshots();
   }

   return stream.map((event){
     return event.docs.map((e)=> e.data()).toList();
   });
 }
}
