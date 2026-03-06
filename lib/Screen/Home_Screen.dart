import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../Models/product.dart';
import 'Add Screen.dart';
import 'Update_Screen.dart';
class Home_screen extends StatefulWidget {
  const Home_screen({super.key});

  @override
  State<Home_screen> createState() => _Home_screenState();
}
class _Home_screenState extends State<Home_screen> {
  @override
  void initState() {
    // TODO: implement initState
    _getProductList();
    print(_product.length);
  }
  List<Product> _product=[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text('Product List',style: TextStyle(
            fontSize: 25,
          fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),
      body: ListView.builder(
          itemCount: _product.length,
          itemBuilder: (context,index){
            final item = _product[index];

            return ListTile(
              leading: Container(
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(10),
                ),
                width: 55,height: 60,
                child: Image.network(
                  height: 45,width: 45,
                  item.url,errorBuilder:(_,__,___) {
                  return Icon(Icons.error,size: 40,);
                },),
                
              ),
              title: Text("Name: ${item.name }",style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 15,
              )),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("code: 556", style: TextStyle(

                    fontSize: 15,
                  ),),
                  Row(
                   spacing: 40,
                    children: [
                      Text('Quntity: ${item.qty }',style: TextStyle(
                        fontWeight:FontWeight.w800,
                      ),),
                      Text('Unit Price: ${item.unit_price }',style: TextStyle(
                        fontWeight:FontWeight.w800,
                      ),),
                    ],
                  ),
                ],
              ),
              trailing: PopupMenuButton<ProductOption>(
                  itemBuilder: (context){
                return [PopupMenuItem(
                    value: ProductOption.Update,
                    child: Text("Update")),
                PopupMenuItem(
                    value: ProductOption.Delete,
                    child: Text("Delete"))
                ];
              },
              onSelected:(ProductOption selectedopt){
                   if(selectedopt==ProductOption.Update){print(selectedopt);
                     Navigator.push(context, MaterialPageRoute(builder: (context)=>UpdateScreen()));
                   }
                   
            }
              ),
            );
          }
      ),
         floatingActionButton:
        FloatingActionButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => Add_Product()));
        },
    child: Icon(Icons.add),
    )
    );
  }
  Future<void> _getProductList()async{

    Uri uri = Uri.parse(" getProduct_url");
    Response response= await get(uri);
    debugPrint(response.body);
    if(response.statusCode==200){
      final decodedjson=jsonDecode(response.body);
      for(Map<String,dynamic>productjeson in decodedjson['data']) {
        Product product = Product();

        product.id=productjeson['id'];
        product.name=productjeson['ProductName'];
        product.code=productjeson['ProductCode'];
        product.url=productjeson['Img'];
        product.qty=productjeson['Qty'];
        product.unit_price=productjeson['UnitPrice'];
        product.total_price=productjeson['TotalPrice'];

        _product.add(product);

      }
    }
    setState(() {});
  }
}


enum ProductOption {
Update,
  Delete
}