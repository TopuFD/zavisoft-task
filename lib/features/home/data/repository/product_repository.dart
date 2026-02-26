import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductRepository {

  Future<List<ProductModel>> getProducts() async {
    final res = await http.get(Uri.parse("https://fakestoreapi.com/products"));
    final List data = jsonDecode(res.body);
    return data.map((e) => ProductModel.fromJson(e)).toList();
  }


}