// import 'dart:convert';

// import 'package:riverpodproject/model/product_model.dart';
// import 'package:http/http.dart' as http;

// class ProductService {
//   Future<List<ProductModel>> fetchProducts() async {
//     final response = await http.get(
//       Uri.parse("https://fakestoreapi.com/products")
//     );
//     try{
//       if(response.statusCode == 200){
//         final List decodedData = json.decode(response.body);
//         return decodedData.map((product)=> ProductModel.fromJson(product)).toList();
//       }else{
//         throw Exception('Failed to load products');
//       }
//     }
//     catch(e){
//       throw Exception('Failed to load products: $e');
//     }
//   }
// }

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:riverpodproject/model/product_model.dart';

class ProductService {
  static final Dio _dio= Dio();
   Future<List<ProductModel>> fetchDioProducts() async {
    try{
      final response = await _dio.get("https://fakestoreapi.com/products");
      if (response.statusCode == 200){
        final data = response.data;
        if(data is List){
          return data.map((json)=> ProductModel.fromJson(json)).toList();
        }else{
          print("Error : Expected a list but got ${data.runtimeType}");
          throw Exception(
            "Failed to load products with Dio : expected a list but got ${data.runtimeType}",
          );
        }
      }else{
        print("Error fetching products with Dio : ${response.statusCode}");
        throw Exception(
          "failed to load products with Dio : ${ response.statusCode}"
        );
      }

    }catch(e){
      print("Error fetching products with Dio : $e");
      throw Exception(" failed to load products with Dio: $e");

    }
  }

}