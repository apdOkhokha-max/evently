class MyUser {
static const String collectionName='User';
String id;
String name;
String email;
MyUser({required this.name,required this.id,required this.email});

///json=>object
MyUser.fromJson(Map<String,dynamic>json):this(
  id: json['id'],
  email: json['email'],
  name: json['name']
);

///object=>json
Map<String,dynamic>tojson(){
  return{
    'id':id,
    'name':name,
    'email':email
  };
}
}