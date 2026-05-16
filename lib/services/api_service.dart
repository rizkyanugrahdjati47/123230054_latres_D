import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {

  static Future<List<ProductModel>> getProducts() async {

    final response = await http.get(
      Uri.parse('https://dummyjson.com/products'),
    );

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      List products = data['products'];

      return products.map((e) {

        return ProductModel.fromJson(e);

      }).toList();

    } else {

      throw Exception("Gagal ambil data");

    }
  }
}