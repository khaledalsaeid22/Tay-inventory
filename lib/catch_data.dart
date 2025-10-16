import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:inventory_scanner/item_model.dart';

class ItemCatche{
  static const String apiUrl = 'https://tay-inventory.vercel.app/api/products';
  static const String boxName = 'productsBox';
  
  final Box<InventoryItem> productsBox = Hive.box<InventoryItem>(boxName);


  Future<int> fetchAndCatchProducts() async{
    final response = await http.get(Uri.parse(apiUrl));

    if(response.statusCode == 200){
      final dynamic decoded = json.decode(response.body);

    
      List<dynamic>? jsonList;
      if (decoded is List) {
        jsonList = decoded;
      } else if (decoded is Map<String, dynamic>) {
        
        if (decoded['products'] is List) {
          jsonList = decoded['products'] as List<dynamic>;
        } else if (decoded['data'] is List) {
          jsonList = decoded['data'] as List<dynamic>;
        } else {
         
          jsonList = null;
        }
      }

      if (jsonList == null) {
        throw Exception("Unexpected API response shape: expected a List of products or an object with a 'products' key. Got: ${decoded.runtimeType}");
      }
      await productsBox.clear();

      int count =0;
      for (var jsonItem in jsonList) {
        if(jsonItem is Map<String, dynamic>){
          final item = InventoryItem.fromJson(jsonItem);
          await productsBox.put(item.barcode, item); 
          count++;

        }else{
          print('skiped $jsonItem');
        }
        
       
        
       
       
      }
      print('done api set');

      return count;


    }else{
      throw Exception('Failed to fetch products Status code: ${response.statusCode}');
    }
  }
   InventoryItem? getProductByBarcode(String barcode) {
    return productsBox.get(barcode);
   }
   Future<void> clearCache() => productsBox.clear();
   List<InventoryItem> getAllProducts() => productsBox.values.toList();
}