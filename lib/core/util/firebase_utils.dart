import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/util/Event.dart';
import 'package:evently/core/util/My_User.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseUtils {
  static CollectionReference<MyUser>getUsersCollection(){
    return
      FirebaseFirestore.instance.collection(MyUser.collectionName)
        .withConverter<MyUser>(
        fromFirestore: (snapshot, options) =>
            MyUser.fromJson(snapshot.data()!),
        toFirestore: (user, options) =>user.tojson() );
  }
  static CollectionReference<Event>getEventCollection(){
    return
      FirebaseFirestore.instance.collection(Event.CollectionName)
          .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromJson(snapshot.data()!),
          toFirestore: (Event, options) =>Event.tojson() );
  }


  static Future<void> addUserInFireStor(MyUser myuser) {
    return getUsersCollection().doc(myuser.id).set(myuser);
  }
  static Future<MyUser?> getUesrFromFireStor(String uId)async{
    var doc= await getUsersCollection().doc(uId).get();
    return doc.data();
  }
  static Stream<List<Event>> getEventsStream() {
    return getEventCollection().snapshots().map(
          (snapshot) => snapshot.docs.map((doc) => doc.data()).toList(),
    );
  }

  static Future<void> updateEvent(Event event) async {
    await getEventCollection()
        .doc(event.eventId)
        .set(event);
  }

  static Future<void> deleteEvent(Event event) async {
    await getEventCollection()
        .doc(event.eventId)
        .delete();
  }


}