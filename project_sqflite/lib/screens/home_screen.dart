import 'package:flutter/material.dart';
import 'package:project_sqflite/models/user_model.dart';
import 'package:project_sqflite/service/user_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    Future<List<UserModel>> getUsersData() async{
      return await UserService().getUsers();
    }
        return Scaffold(
      appBar: AppBar(title: Text("HomeScreen"),),
      body: FutureBuilder<List<UserModel>>(
        builder:(context,snapshot){
          if(!snapshot.hasData){
            return Center(child: CircularProgressIndicator(),);
          }
          final users = snapshot.data!;
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context,index){
              final user = users[index];
              return ListTile(
                title: Text(user.name),
                subtitle: Text("${user.email} && ${user.password}"),
              );
            });
        },
       future:getUsersData(),),
    );
  }
}