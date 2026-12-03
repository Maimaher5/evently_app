class MyUser {
// Collection Name
  static String collectionName = 'users';

// Attributes
  String id ;
  String name ;
  String email ;

// Constructor
  MyUser({required this.id , required this.name,
  required this.email});

//  json => object
  MyUser.fromJson(Map<String,dynamic>json):this(
    id:json['id'],
    email:json['email'],
    name: json['name'],
  );

// object => json
  Map<String,dynamic>toJson (){
    return{
      'id' : id ,
      'name': name ,
      'email' : email,
    };
  }

}