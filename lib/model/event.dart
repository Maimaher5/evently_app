import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static String collectionName = 'event';

  int id ;
  String eventId ;
  String title ;
  String desc ;
  String image ;
  String eventName ;
  DateTime eventDate ;
  String eventTime ;
  List<String> usersFav;

  Event({required this.id,
    required this.title , required this.image , this.eventId = '',
  required this.desc , required this.eventName ,required this.eventDate,
  required this.eventTime , this.usersFav =const []});

  factory Event.fromJson(Map<String,dynamic>json){
    return Event(
    id:json['id'],
    eventId:json['eventId'],
    title:json['title'],
    desc:json['desc'],
    eventName: json['eventName'],
    image: json['image'],
    eventTime: json['eventTime'],
    // usersFav: (json['usersFav']?.map((e){
    //   return e.toString();
    // }).toList())??[],
      usersFav: List<String>.from(json['usersFav'] ?? []),
    eventDate: (json["eventDate"] as Timestamp).toDate(),
    );
  }

  Map<String,dynamic>toJson (){
    return{
      'id' : id ,
      'eventId' : eventId ,
      'title' : title ,
      'desc': desc ,
      'image' : image,
      'eventName' : eventName,
      'eventDate' : eventDate,
      'eventTime' : eventTime,
      'usersFav' : usersFav,
    };
  }

//  Map<Object, Object?> toMap() {}
}