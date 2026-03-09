import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodproject/provoider/product_provider.dart';

class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allproducts = ref.watch(
      fetchProductsProviderProvider,
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Screen'),
    ),
    body: allproducts.when(data:(products){
      return ListView.builder(
        itemCount: products.length,
        itemBuilder: (context,index){
          final singleproduct = products[index];
          var listTile = ListTile(
            
            leading: Image.network(singleproduct.image),
            title: Text(singleproduct.title),
            subtitle: Text('\$${singleproduct.price}'),
          );
          return listTile;
        },
      );
        
    }, error: (error,_)=>Center(child: Text("Error : ${error}"),), loading: ()=> Center(child: CircularProgressIndicator(),)),
    );
  }
}