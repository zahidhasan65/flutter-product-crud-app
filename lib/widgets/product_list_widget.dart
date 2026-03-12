import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../Models/product.dart';
import '../Screen/Update_Screen.dart';
import '../Utils/url.dart';

class ProductList extends StatefulWidget {
  const ProductList({
    super.key,
    required this.productlist, required this.refreshList,
  });

  final List<Product> productlist;
  final VoidCallback refreshList;

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {

  int? deletingIndex;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.productlist.length,
      itemBuilder: (context, index) {

        final item = widget.productlist[index];

        return ListTile(

          leading: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            width: 55,
            height: 60,
            child: Image.network(
              item.url,
              height: 55,
              width: 60,
              errorBuilder: (_, __, ___) {
                return const Icon(Icons.error, size: 40);
              },
            ),
          ),

          title: Text(
            "Name: ${item.name}",
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),

          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Code: ${item.code}",
                style: const TextStyle(fontSize: 15),
              ),

              Row(
                children: [

                  Text(
                    'Quantity: ${item.qty}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w800),
                  ),

                  const SizedBox(width: 40),

                  Text(
                    'Unit Price: ${item.unit_price}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w800),
                  ),

                ],
              ),
            ],
          ),

          trailing: Visibility(

            visible: deletingIndex != index,

            replacement: const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(),
            ),

            child: PopupMenuButton<ProductOption>(
              itemBuilder: (context) {
                return const [

                  PopupMenuItem(
                    value: ProductOption.Update,
                    child: Text("Update"),
                  ),

                  PopupMenuItem(
                    value: ProductOption.Delete,
                    child: Text("Delete"),
                  ),

                ];
              },

              onSelected: (ProductOption selectedopt)async {

                if (selectedopt == ProductOption.Update) {
                  {
                    final result= await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UpdateScreen(product: item,)),
                    );
                    if (result == true) {
                      widget.refreshList();
                    }
                  }

                }

                else if (selectedopt == ProductOption.Delete) {

                  deleteProductList(item.id, index);

                }

              },
            ),
          ),
        );
      },
    );
  }

  Future<void> deleteProductList(String id, int index) async {

    setState(() {
      deletingIndex = index;
    });

    Uri uri = Uri.parse(Url.deleteProduct_url(id));
    Response response = await get(uri);

    print(response.body);

    if (response.statusCode == 200) {

      widget.productlist.removeAt(index);

    }

    setState(() {
      deletingIndex = null;
    });
  }

}

enum ProductOption { Update, Delete }