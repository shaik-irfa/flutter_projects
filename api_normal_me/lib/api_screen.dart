import 'dart:convert';

import 'package:api_normal_me/user_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiScreen extends StatefulWidget {
  const ApiScreen({super.key});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {

  List<UserModel> Users = [];
  bool isLoading = true;

  Future<void> fetchUsers() async{
    final Url = Uri.parse("https://fakestoreapi.com/products");
    final response = await http.get(Url);

    if(response.statusCode == 200){
      List jsonData =  jsonDecode(response.body);
      Users = jsonData.map((json)=> UserModel.fromJson(json)).toList();

    }
    setState(() {
      isLoading = false;
    });
  }
  
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchUsers();
  }



  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        title: Text("welcome to display sreen"),
      ),
      body: isLoading
      ? Center(child: CircularProgressIndicator(),)
      :ListView.builder(
        itemCount: Users.length,
        itemBuilder:(context,index){
          final user = Users[index];
          return ListTile(
            leading: Image.network(
              user.image,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(user.title),
          );
        })
    );
  }
}