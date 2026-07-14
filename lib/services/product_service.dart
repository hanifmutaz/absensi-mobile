import 'dart:io';

import 'package:get/get.dart';
import 'package:uas_absensi/model/product.dart';

class ProductService extends GetConnect {
  ProductService() {
    httpClient.baseUrl = "https://dummyjson.com";
  }

  // REST API - contoh GET biasa (tidak butuh token) buat nampilin
  // katalog produk perusahaan di halaman Home.
  Future<List<Product>> getProducts() async {
    final response = await get("/products?limit=10");
    if (response.status.code == HttpStatus.ok) {
      final data = response.body["products"] as List;
      return data.map((e) => Product.fromMap(e)).toList();
    }
    return [];
  }
}
