
import 'dart:convert';

import 'package:api_fetch_dotg/models/user_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
final usersProvider = FutureProvider<List<UserModel>>((ref) async{
  final url = Uri.parse("https://jsonplaceholder.typicode.com/users");
  final response = await http.get(url);

  if(response.statusCode == 200){
    final List data = jsonDecode(response.body);
    return data.map((json)=> UserModel.fromJson(json)).toList();
  }else{
    throw Exception("api fetching failed ");
  }
});