import 'package:store_app/constanc.dart';
import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class CaigoryService {
  Future<List<ProductModel>> getCatigoryProducts(
      {required String catigoryName}) async {
    // http.Response response = await http.get(
    //     Uri.parse('https://fakestoreapi.com/products/category/$catigoryName'));

    List<dynamic> date = await Api().get(url: KCatigoryApi + catigoryName);

    List<ProductModel> productList = [];
    for (int i = 0; i < date.length; i++) {
      productList.add(
        ProductModel.fromJson(date[i]),
      );
    }
    return productList;
  }
}
