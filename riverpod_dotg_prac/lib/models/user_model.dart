import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';



@JsonSerializable()
class UserModel {
  final int id;
  final String title;
  final String discription;
  final String image;
  UserModel({
    required this.id,
    required this.title,
    required this.discription,
    required this.image
  });

  factory UserModel.fromJson(Map<String,dynamic> Json)=>
  _$UserModelFromJson(Json);

  Map<String,dynamic> toJson()=> _$UserModelToJson(this);
}