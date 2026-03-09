import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:riverpod_dotg_prac/models/user_model.dart';

final usersProvider = FutureProvider<List<UserModel>>((ref) async{
  final url = Uri.parse("https://fakestoreapi.com/products");
  final Response = await get(url);
  if(Response.statusCode==200){
    final List data = jsonDecode(Response.body);
    return data.map((json)=>UserModel.fromJson(json)).toList();
  }else{
    throw Exception("api fetching failed ");
  }


});