import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../Models/product.dart';
import '../Utils/url.dart';
import '../widgets/product_list_widget.dart';
import 'Add Screen.dart';

class Home_screen extends StatefulWidget {
  const Home_screen({super.key});

  @override
  State<Home_screen> createState() => _Home_screenState();
}

class _Home_screenState extends State<Home_screen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getProductList();

  }

  final List<Product> _product = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(
          'Product List',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body:
      ProductList(productlist:  _product, refreshList: _getProductList,),
      floatingActionButton: FloatingActionButton(
        onPressed: () async{
          final result= await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Add_Product()),
          );
        if(result==true)
          _getProductList();
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> _getProductList() async {
    _product.clear();

    Uri uri = Uri.parse(Url.getProduct_url);
    Response response = await get(uri);
    debugPrint(response.body);
    if (response.statusCode == 200) {
      final decodedjson = jsonDecode(response.body);
      for (Map<String, dynamic> productjeson in decodedjson['data']) {
        Product product = Product();

        product.id = productjeson['_id'].toString();
        product.name = productjeson['ProductName'].toString();
        product.code = productjeson['ProductCode'].toString();
        product.url = productjeson['Img'].toString();
        product.qty = productjeson['Qty'].toString();
        product.unit_price = productjeson['UnitPrice'].toString();

        _product.add(product);
      }
    }
    setState(() {});
  }

}




