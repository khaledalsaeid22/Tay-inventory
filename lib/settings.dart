import 'package:flutter/material.dart';
import 'package:inventory_scanner/catch_data.dart';
import 'package:inventory_scanner/item_model.dart';

class Items extends StatefulWidget {
  const Items({super.key});

  @override
  State<Items> createState() => _SettingsState();
}

class _SettingsState extends State<Items> {
  final ItemCatche catcheDate = ItemCatche();
  List<InventoryItem> ItemList = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadData();
    
  }

  void loadData(){
    setState(() {
      isLoading = true;
    });
    List<InventoryItem> Items = catcheDate.getAllProducts();
    setState(() {
      ItemList = Items;
      isLoading = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: ItemList.length,
      itemBuilder: (context, index){
        final item = ItemList[index];
        return Container(
          padding: EdgeInsets.all(8),
          margin: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(123, 255, 109, 64),
            borderRadius: BorderRadius.all(Radius.circular(12))
          ),
          child: ListTile(
            title: Text(item.itemName),
            subtitle: Text( 'البار كود : ${item.barcode}  |  السعر : ${item.price}   |    الوحدات  : ${item.part}'     ),
          ),
        );
      }
      );
  }
}