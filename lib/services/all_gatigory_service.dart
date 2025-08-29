import 'package:store_app/constanc.dart';
import 'package:store_app/helper/api.dart';

class AllGatigoriesService {
  Future<List<dynamic>> getAllCatigories() async {
    List<dynamic> date = await Api().get(url: KAllCatigoryApi);

    return date;
  }
}
