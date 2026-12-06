import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evantly_app/core/utiles/app_colors.dart';
import 'package:evantly_app/l10n/app_localizations.dart';
import 'package:evantly_app/providers/user_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/custom_textField.dart';
import '../../../core/utiles/app_sizes.dart';
import '../../../firebase_utils.dart';
import '../../../model/event.dart';
import 'event_item.dart';

class FavoriteTab extends StatefulWidget {
  FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  late UserProvider userProvider;
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserProvider>(context);
    final userId = userProvider.currentUser?.id;
    if (userId == null) {
      return const Center(child: Text('Please log in'));
    }
    return Column(
      children: [
        CustomTextField(
          hintText: AppLocalizations.of(context)!.search_for_event,
          hintStyle: Theme.of(context).textTheme.bodyLarge,
          suffixIcon: Icon(Icons.search ,size: 30 , color: Theme.of(context).primaryColor ,),
          onChanged: (text) {
            setState(() {
              searchText = text.trim().toLowerCase();
            });
          },
        ),
        SizedBox(height: AppSize.getHeight(context)*.02,),
        Expanded(child: StreamBuilder(
            stream: getEventsStream(userId),
            builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator(),);
            } else if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()),);
            } else {
              var events = snapshot.data ?? [];
              final query = searchText.trim().toLowerCase();

              final filteredEvents = query.isEmpty
                  ? events
                  : events.where((event) {
                return event.eventName.toLowerCase().contains(query) ||
                    event.title.toLowerCase().contains(query);
              }).toList();
              if (filteredEvents.isEmpty) {
                return Center(
                  child: Text(AppLocalizations.of(context)!.no_events_found),
                );
              }
              return ListView.separated(
                itemBuilder: (context, index) {
                  return EventItem(event: filteredEvents[index]);
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: AppSize.getHeight(context) * .04);
                },
                itemCount: filteredEvents.length,
              );
            }
          }
        ),
        ),
      ],
    );
  }

Stream<List<Event>> getEventsStream(String userId) {
   // String userId = userProvider.currentUser!.id;
    var collection =  FirebaseUtils.getEventCollections();
    var stream = collection.where('usersFav', arrayContains: userId).snapshots();

    return stream.map((event){
      return event.docs.map((e){
        return e.data();
      }).toList();
    });
  }

  void searchByEventName(String eventName){
  }
}
