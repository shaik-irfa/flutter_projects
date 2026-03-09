class user{
final int id;
final String name;
final String username;

  user({
    required this.id,
    required this.name,
    required this.username

  });

  factory user.fromJson(Map<String,dynamic> json){
    return user(
      id:json['id'],
      name: json['name'],
      username: json['username'] 
      );
  }
}