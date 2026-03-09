import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpodproject/model/product_model.dart';
import 'package:riverpodproject/service/product_service.dart';
part  'product_provider.g.dart';
@riverpod
  Future<List<ProductModel>> fetchProductsProvider( FetchProductsProviderRef ref) async{
    return await ProductService().fetchDioProducts();
  }