import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../Utils/url.dart';

class Add_Product extends StatefulWidget {
  const Add_Product({super.key});

  @override
  State<Add_Product> createState() => _Add_ProductState();
}

class _Add_ProductState extends State<Add_Product> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _codecontroller = TextEditingController();
  final TextEditingController _quantitycontroller = TextEditingController();
  final TextEditingController _pricecontroller = TextEditingController();
  final TextEditingController _urlcontroller = TextEditingController();
  bool inprogress = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Product')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter product name';
                      }
                      return null;
                    },
                    textInputAction: TextInputAction.next,
                    controller: _namecontroller,
                    decoration: InputDecoration(
                      labelText: ('Add Product Name'),
                      hintText: "Name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter product code';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: _codecontroller,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: ('Add Product Code'),
                      hintText: "Code",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter product qntity';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: _quantitycontroller,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: ('Add Product Qntity'),
                      hintText: "Quiny",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter product price';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.numberWithOptions(),

                    controller: _pricecontroller,

                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: ('Add Product Price'),
                      hintText: "Price",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter product image URL';
                      }
                      return null;
                    },
                    controller: _urlcontroller,
                    decoration: InputDecoration(
                      labelText: ('Add Product image URL'),
                      hintText: "URL",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: Visibility(
                      visible: inprogress == false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: ElevatedButton(
                        onPressed: addproduct,
                        child: Text(
                          "Submit",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }



  Future<void> addproduct() async {
    if (_formkey.currentState!.validate() == false) {
      return;
    }
    inprogress = true;
    setState(() {});

    Uri uri = Uri.parse(Url.addProduct_url);


    Map<String, dynamic> data_body = {
      "ProductName": _namecontroller.text,
      "ProductCode": _codecontroller.text,
      "Img": _urlcontroller.text,
      "Qty": _quantitycontroller.text,
      "UnitPrice": _pricecontroller.text,

    };
    Response response = await post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data_body),
    );
    print((response.statusCode));
    print('                                         ');
    print(response.body);
    if (response.statusCode == 200) {
      final decode_body = jsonDecode(response.body);
      if (decode_body['status'] == "success") {

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Product Created Successfully")));
      }
      else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Something Wrong",style: TextStyle(color: Colors.red),)));
      }
      Navigator.pop(context, true);
    }

    inprogress = false;
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _urlcontroller.dispose();
    _pricecontroller.dispose();
    _quantitycontroller.dispose();
    _codecontroller.dispose();
    _namecontroller.dispose();
    super.dispose();
  }
}
