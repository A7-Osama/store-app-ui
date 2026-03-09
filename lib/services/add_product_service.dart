import 'package:store_app/constants.dart';
import 'package:store_app/helper/api.dart';
import 'package:store_app/models/add_product_model.dart';
import 'package:store_app/models/product_model.dart';

class AddProductService {
  Future<dynamic> addProduct({required AddProductModel product}) async {
    Map<String, dynamic> data = await Api().post(
      url: kProductsURL,
      body: {
        'title': product.title,
        'price': product.price,
        'description': product.desc,
        'image': product.image,
        'category': product.category,
      },
      token: null, //this Line is my own addition ^_^
    );
    return ProductModel.fromJson(data);
  }
}
