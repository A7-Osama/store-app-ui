import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product_service.dart';
import 'package:store_app/widget/custom_button.dart';
import 'package:store_app/widget/custom_textfield.dart';

class PopUpBox {
  void showPopup(BuildContext context, ProductModel mProduct) {
    String? title, desc, price, img;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Text("Enter Details"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                CustomTextfield(
                  hinText: 'Product Name ..',
                  onChange: (data) => title = data,
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinText: 'Description ..',
                  onChange: (data) => desc = data,
                  txtInput: TextInputType.number,
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinText: 'Price ..',
                  onChange: (data) => price = data,
                ),
                SizedBox(height: 10),
                CustomTextfield(
                  hinText: 'Image ..',
                  onChange: (data) => img = data,
                ),
                SizedBox(height: 30),
                CustomButton(
                  text: 'Update',
                  onTap: () async {
                    try {
                      await upDateProd(title, price, desc, img, mProduct);
                      debugPrint(' :::::  SUCCESS!!!  :::::: ');
                    } catch (e) {
                      debugPrint(e.toString());
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
              /* style: ButtonStyle(
              ), */
            ),
          ],
        );
      },
    );
  }

  Future<dynamic> upDateProd(
    String? title,
    String? price,
    String? desc,
    String? img,
    ProductModel mProduct,
  ) async {
    return await UpdateProductService().updateProduct(
      title: title ?? mProduct.title,
      price: price ?? (mProduct.price).toString(),
      desc: desc ?? mProduct.description,
      img: img ?? mProduct.image,
      category: mProduct.category,
      id: mProduct.id,
    );
  }
}
