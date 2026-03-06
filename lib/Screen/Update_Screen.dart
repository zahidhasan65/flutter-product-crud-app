import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key});



  @override
  State<UpdateScreen> createState() => _Add_ProductState();

}

class _Add_ProductState extends State<UpdateScreen> {
  final  GlobalKey<FormState> _formkey= GlobalKey<FormState>();
  final TextEditingController _namecontroller= TextEditingController();
  final TextEditingController _codecontroller= TextEditingController();
  final TextEditingController _quantitycontroller= TextEditingController();
  final TextEditingController _pricecontroller= TextEditingController();
  final TextEditingController _urlcontroller= TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Product'),
      ),
      body: Form(
        key: _formkey,
        child:
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: _namecontroller,
                    decoration: InputDecoration(
                        labelText: ('Update Product Name'),
                        hintText: "Name",
                        border: OutlineInputBorder(borderRadius:
                        BorderRadius.circular(8))
                    )
                ), SizedBox(height: 10,),
                TextFormField(
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: _codecontroller,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                        labelText: ('Update Product Code'),
                        hintText: "Code",
                        border: OutlineInputBorder(borderRadius:
                        BorderRadius.circular(8))
                    )
                ), SizedBox(height: 10,),
                TextFormField(
                    keyboardType: TextInputType.numberWithOptions(),
                    controller: _quantitycontroller,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                        labelText: ('Update Product Qntity'),
                        hintText: "Qutiny",
                        border: OutlineInputBorder(borderRadius:
                        BorderRadius.circular(8))
                    )
                ), SizedBox(height: 10,),
                TextFormField(
                    keyboardType: TextInputType.numberWithOptions(),

                    controller: _pricecontroller,

                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                        labelText: ('Update Product Price'),
                        hintText: "Price",
                        border: OutlineInputBorder(borderRadius:
                        BorderRadius.circular(8))
                    )
                ), SizedBox(height: 10,),
                TextFormField(
                    controller: _urlcontroller,
                    decoration: InputDecoration(
                        labelText: ('Update Product image URL'),
                        hintText: "URL",
                        border: OutlineInputBorder(borderRadius:
                        BorderRadius.circular(8))
                    )
                ), SizedBox(height: 10,),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(

                      onPressed: (){}, child: Text("Submit",style:TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                  ),

                  )),
                )


              ],
            ),
          ),
        ),

      ),
    );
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
