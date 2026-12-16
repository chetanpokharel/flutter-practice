class UserModel{
final int userId;   //final = value cannot be changed after initialization
final String name;
final bool isLogged;


UserModel({
required this.userId, //required = value must be provied when creating an instance of the class
required this.name,
required this.isLogged,
});
 
factory UserModel.fromJson(Map<String, dynamic> json) {   //map = stores data in key value pair; factory = it's a constructor that returns an object. normala cons can't have return
return UserModel(
  userId: json['user_id'],
  name: json['user_name'],
  isLogged: true,
  );    
 }
}