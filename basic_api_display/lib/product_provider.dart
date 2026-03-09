import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'product_model.dart';

// FutureProvider to fetch products from API
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final response = await http.get(Uri.parse('https://fakestoreapi.com/products'));
  if (response.statusCode == 200) {
    final List jsonData = json.decode(response.body);
    // Convert each JSON item to Product
    return jsonData.map((e) => Product.fromJson(e)).toList();
  } else {
    throw Exception('Failed to fetch products');
  }
});
  