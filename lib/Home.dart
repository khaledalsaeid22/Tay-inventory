import 'package:flutter/material.dart';
import 'package:inventory_scanner/refresh.dart';
import 'package:inventory_scanner/scanner.dart';
import 'package:inventory_scanner/settings.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0;
  final List<Widget> screens = [
    Scanner(),
    Items(),
    Refresh()


  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:screens[currentIndex] ,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
            currentIndex = index;
          });
        },
        items: [
            BottomNavigationBarItem(icon: Icon(Icons.scanner),label: 'Scanner'),
            BottomNavigationBarItem(icon: Icon(Icons.production_quantity_limits), label: 'Items'),
            BottomNavigationBarItem(icon: Icon(Icons.refresh), label: 'Refresh')
      ]),
    );
  }
}