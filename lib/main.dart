import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:inventory_scanner/app.dart';
import 'package:inventory_scanner/item_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized;
  await Hive.initFlutter();
  Hive.registerAdapter(InventoryItemAdapter());
  await Hive.openBox<InventoryItem>('ProductsBox');
  runApp(MainApp());
}
