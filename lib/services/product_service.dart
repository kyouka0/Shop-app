import 'package:dio/dio.dart';
import 'package:flutter_application_6/model/product_model.dart';

class ProductService {
  static Dio dio = Dio();
  static Future<ProductModel> getAll() async {
    try {
      Response response = await dio.get(
        "https://iats.runasp.net/api/Product/GetProducts",
      );
      return ProductModel.fromJson(response.data);
    } on DioException catch (er) {
      throw (er);
    } catch (err) {
      throw (err);
    }
  }
}
