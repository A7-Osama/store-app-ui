import 'package:store_app/constants.dart';
import 'package:store_app/helper/api.dart';

class UpdateProductService {
  Future<dynamic> updateProduct({
    required String title,
    required String price,
    required String desc,
    required String img,
    required String category,
    required int id,
  }) async {
    Map<String, dynamic> data = await Api().put(
      url:
          '$kProductsURL'
          '$id',
      body: {
        'title': title,
        'price': price,
        'description': desc,
        'image': img,
        'category': category,
      },
      token: null, //this Line is my own addition ^_^
    );
    return data;
  }
}
