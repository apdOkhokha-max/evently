import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String CollectionName='Events';
  String eventId;
  int id;
  String title;
  String desc;
  String image;
  String eventName;
  DateTime eventDate;
  String eventTime;
  List<String>userfav;
  Event({required this.title,required this.image,required this.desc,required this.id,
  required this.eventDate,required this.eventName,required this.eventTime, this.eventId='',
  this.userfav=const[]});

  Event.fromJson(Map<String,dynamic>json):this(
    eventId: json[ ' eventId'],
    userfav: List<String>.from(json['userfav'] ?? []),
    id: json[ 'id'],
      title: json['title'],
      desc: json['desc'],
      eventName: json['eventName'],
    image: json['image'],
    eventTime: json[  'eventTime'],
    eventDate: (json['eventDate'] as Timestamp).toDate(),

  );



  Map<String,dynamic>tojson(){
    return{
      'userfav':userfav,
      'id':id,
      ' eventId':eventId,
      'title':title,
      'desc':desc,
      'image':image,
      'eventName':eventName,
      'eventDate':eventDate,
      'eventTime':eventTime
    };
  }


}