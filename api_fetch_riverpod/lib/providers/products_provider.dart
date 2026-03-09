import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../product_model.dart';

final productsProvider = FutureProvider<List<ProductModel>>((ref) async {
  final url = Uri.parse("https://fakestoreapi.com/products");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    List jsonData = jsonDecode(response.body);
    return jsonData.map((json) => ProductModel.fromJson(json)).toList();
  } else {
    throw Exception("API Error");
  }
});
