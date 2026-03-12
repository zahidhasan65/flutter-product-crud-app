import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../Models/product.dart';
import '../Utils/url.dart';


class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key, required this.product});
  final Product product;


  @override
  State<UpdateScreen> createState() => _UpdateScreenState();

}

class _UpdateScreenState extends State<UpdateScreen> {
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _codecontroller = TextEditingController();
  final TextEditingController _quantitycontroller = TextEditingController();
  final TextEditingController _pricecontroller = TextEditingController();
  final TextEditingController _urlcontroller = TextEditingController();
  bool  updateprogress = false;

  @override
  void initState() {
    super.initState();

    _namecontroller.text = widget.product.name;
    _codecontroller.text = widget.product.code;
    _quantitycontroller.text = widget.product.qty;
    _pricecontroller.text = widget.product.unit_price;
    _urlcontroller.text = widget.product.url;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update Product')),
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
                      labelText: ('Update Product Name'),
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
                        return 'Enter product name';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: _codecontroller,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: ('Update Product Code'),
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
                        return 'Enter product name';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: _quantitycontroller,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: ('Update Product Qntity'),
                      hintText: "Qutiny",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (String? value) {
                      if (value?.trim().isEmpty ?? true) {
                        return 'Enter product name';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.numberWithOptions(),

                    controller: _pricecontroller,

                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: ('Update Product Price'),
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
                        return 'Enter product name';
                      }
                      return null;
                    },
                    controller: _urlcontroller,
                    decoration: InputDecoration(
                      labelText: ('Update Product image URL'),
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
                      visible: updateprogress==false,
                      replacement: Center(child: CircularProgressIndicator()),
                      child: ElevatedButton(
                        onPressed: updateproduct,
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
  Future<void> updateproduct() async {
    if (_formkey.currentState!.validate() == false) {
      return;
    }

    setState(() {
      updateprogress = true;
    });

    Uri uri = Uri.parse(Url.updateProduct_url(widget.product.id));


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
        ).showSnackBar(SnackBar(content: Text("Product Updated Successfully")));
      }
      else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Something Wrong",style: TextStyle(color: Colors.red),)));
      }
      Navigator.pop(context, true);
    }


    setState(() {
      updateprogress= false;
    });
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
