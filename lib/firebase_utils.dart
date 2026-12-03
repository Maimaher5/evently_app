import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evantly_app/model/my_user.dart';

import 'model/event.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUserCollections(){
    return FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter<MyUser>(
      fromFirestore:(snapshot, options) => MyUser.fromJson(snapshot.data()!),
      toFirestore:(user, options) => user.toJson(),
    );
  }
  static Future<void> addUsersInFireStore (MyUser myUser){
    CollectionReference<MyUser> collectionRef = getUserCollections();
    DocumentReference<MyUser> docRef = collectionRef.doc(myUser.id);
    return docRef.set(myUser);
  }
  static Future<MyUser?> getUserFromFireStore(String uId)async{
    var doc = await getUserCollections().doc(uId).get();
    return doc.data();

  }
  //todo for Event

  static CollectionReference<Event> getEventCollections(){
    return FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter<Event>(
      fromFirestore:(snapshot, options) => Event.fromJson(snapshot.data()!),
      toFirestore:(user, options) => user.toJson(),
    );
  }
  // static Future<void> addUEventInFireStore (Event event){
  //   CollectionReference<MyUser> collectionRef = getUserCollections();
  //   DocumentReference<MyUser> docRef = collectionRef.doc(event.id);
  //   return docRef.set(event);
  // }
}