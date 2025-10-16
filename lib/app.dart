import 'package:flutter/material.dart';
import 'package:inventory_scanner/Home.dart';
import 'package:inventory_scanner/catch_data.dart';
import 'package:inventory_scanner/settings.dart';

class MainApp extends StatelessWidget {
  MainApp({super.key});
  final ItemCatche catcheDate = ItemCatche();
  final Items set = Items();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              onPressed: () {
                catcheDate.fetchAndCatchProducts();
              },
              icon: Icon(Icons.refresh),
            ),
          ],
          title: Text('Inventory App'),
          backgroundColor: Colors.deepOrangeAccent,
          centerTitle: true,
        ),

        body: const Center(child: Home()),
      ),
    );
  }
}
