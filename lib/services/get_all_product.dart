import 'package:store_app/constanc.dart';
import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class GetAllProduct {
  Future<List<ProductModel>> getAllProduct() async {
    List<dynamic> date =
        await Api().get(url: 'https://fakestoreapi.com/products');
    print(date.length);
    List<ProductModel> productList = [];
    // for (int i = 0; i < date.length; i = i + 1) {
    //   productList.add(
    //     ProductModel.fromJson(date[i]),
    //   );
    //   print(productList.length);
    // }
    print('nomber of data = ${date.length}');
    print('price =${date[1]['price'] + 1}');
    for (int i = 0; i < date.length; i++) {
      try {
        productList.add(ProductModel.fromJson(date[i]));
      } catch (e) {
        print("Error processing item: ${date[i]}, error: $e");
      }
      // print('number of stordge data = ${productList.length}');
    }
    return productList;
  }
}
