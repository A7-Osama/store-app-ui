import 'package:store_app/constants.dart';
import 'package:store_app/helper/api.dart';

class AllCategoriesService {
  Future<List<dynamic>> getAllCategories() async {
    List<dynamic> data = await Api().get(url: kAllCategoriesURL, token: null);
    return data;
  }
}
