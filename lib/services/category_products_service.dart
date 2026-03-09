import 'package:store_app/constants.dart';
import 'package:store_app/helper/api.dart';
import 'package:store_app/models/product_model.dart';

class CategoryProductsService {
  Future<List<ProductModel>> getACategoryProducts({
    required String categoryName,
  }) async {
    List<dynamic> data = await Api().get(
      url: '$kSingleCategorURL$categoryName',
      token: null,
    );

    List<ProductModel> productsList = [];
    for (var i = 0; i < data.length; i++) {
      productsList.add(ProductModel.fromJson(data[i]));
    }
    return productsList;
  }
}
