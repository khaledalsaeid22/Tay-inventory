import 'package:flutter/material.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

class Scanner extends StatefulWidget {
  const Scanner({super.key});

  @override
  State<Scanner> createState() => _ScannerState();
}

class _ScannerState extends State<Scanner> {
  String resultBarcode = '000000';
  String resultBarcodet = '';
  
  late BarcodeViewController controller;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  width: 300,
                  height: 200,
                  child: SimpleBarcodeScanner(
                    scaleHeight: 400,
                    scaleWidth: 600,
                    isShowFlashIcon: true,
                    onScanned: (code) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('scanned'),));
                      setState(() {
                        List<String> parts = code.split('.');
                       
      
                        resultBarcodet = resultBarcode.replaceFirst(RegExp(r'0'), parts[0], -1);
                        
                      });
                    },
                    continuous: true,
                    onBarcodeViewCreated: (BarcodeViewController controller) {
                      this.controller = controller;
                    },
                  )),)
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              height: 400,
              width: double.infinity,
            
              child: Container(
                color: Colors.deepOrangeAccent,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          resultBarcodet, 
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),),
                      ),
                      ElevatedButton(
                        onPressed: (){
      
                      }, 
                      child:Text('catch') 
                      )
                    ],),
                   
                  ],
                ),
              ),
            ),
          ),
         
        ],
      ),
    );
  }
}
