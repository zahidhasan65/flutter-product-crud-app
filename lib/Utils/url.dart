class Url {
  static const String _basic_url='https://crud.teamrabbil.com/api/v1';

  static const String getProduct_url='$_basic_url/ReadProduct';
  static const String addProduct_url='$_basic_url/CreateProduct';
  static  String deleteProduct_url(String id)=>'$_basic_url/DeleteProduct/$id';
  static  String updateProduct_url(String id)=>'$_basic_url/UpdateProduct/$id';


}