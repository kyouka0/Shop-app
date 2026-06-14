import 'package:flutter/material.dart';
import 'package:flutter_application_6/model/product_model.dart';
import 'package:flutter_application_6/services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? model;
  Future<void> getAll() async {
    model = await ProductService.getAll();
    notifyListeners();
  }
}
