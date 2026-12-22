
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/product.dart';

class ProductStorage {
  static const String _storageKey = 'honey_cakery_products';

  static Future<void> saveProducts(List<Product> products) async {
    final preferences = await SharedPreferences.getInstance();

    final productData = products.map((product) {
      return {
        'name': product.name,
        'category': product.category,
        'description': product.description,
        'image': product.image,
      };
    }).toList();

    await preferences.setString(
      _storageKey,
      jsonEncode(productData),
    );
  }

  static Future<List<Product>?> loadProducts() async {
    final preferences = await SharedPreferences.getInstance();

    final savedData = preferences.getString(_storageKey);

    if (savedData == null) {
      return null;
    }

    try {
      final List<dynamic> decodedData = jsonDecode(savedData);

      return decodedData.map((item) {
        return Product(
          name: item['name'] as String,
          category: item['category'] as String,
          description: item['description'] as String,
          image: item['image'] as String,
        );
      }).toList();
    } catch (error) {
      return null;
    }
  }
}
