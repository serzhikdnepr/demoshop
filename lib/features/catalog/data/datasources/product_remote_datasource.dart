import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:test_shop/core/error/exceptions.dart';
import 'package:test_shop/features/catalog/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductDetails(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl({required this.dio});

  Future<List<ProductModel>> _loadFromAssets() async {
    final raw = await rootBundle.loadString('assets/data/products.json');
    final List<dynamic> list = json.decode(raw) as List<dynamic>;
    return list
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      return await _loadFromAssets();
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<ProductModel> getProductDetails(int id) async {
    try {
      final all = await _loadFromAssets();
      return all.firstWhere((p) => p.id == id);
    } catch (e) {
      throw ServerException();
    }
  }
}
