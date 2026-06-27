import 'package:dio/dio.dart';

import '../../../core/network/api_endpoints.dart';
import '../../../core/network/dio_client.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

class ProductRepository {
  final Dio _dio = DioClient.dio;


  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get(
        ApiEndpoints.products,
        queryParameters: {
          "limit": 194,
        },
      );

      final List products = response.data["products"];

      return products
          .map((e) => ProductModel.fromJson(e))
          .toList();

    } on DioException catch (e) {
      throw Exception(
        e.message ?? "Failed to load products",
      );
    }
  }



  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await _dio.get(
        "${ApiEndpoints.products}/$id",
      );

      return ProductModel.fromJson(response.data);

    } on DioException catch (e) {
      throw Exception(
        e.message ?? "Failed to load product",
      );
    }
  }



  Future<List<ProductModel>> searchProducts(
    String query,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.search,
        queryParameters: {
          "q": query,
        },
      );

      final List products = response.data["products"];

      return products
          .map((e) => ProductModel.fromJson(e))
          .toList();

    } on DioException catch (e) {
      throw Exception(
        e.message ?? "Search failed",
      );
    }
  }



  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(
        ApiEndpoints.categories,
      );


      final List categories = response.data;


      return categories
          .map((e) => CategoryModel.fromJson(e))
          .toList();


    } on DioException catch (e) {
      throw Exception(
        e.message ?? "Failed to load categories",
      );
    }
  }





  Future<List<ProductModel>> getProductsByCategory(
    String category,
  ) async {

    try {

      final response = await _dio.get(
        "${ApiEndpoints.categoryProducts}/$category",
      );


      final List products =
          response.data["products"];


      return products
          .map((e) => ProductModel.fromJson(e))
          .toList();


    } on DioException catch (e) {

      throw Exception(
        e.message ?? "Failed to load category products",
      );

    }

  }






  Future<List<ProductModel>> getMoreProducts({
    required int skip,
    int limit = 20,
  }) async {

    try {

      final response = await _dio.get(
        ApiEndpoints.products,
        queryParameters: {
          "skip": skip,
          "limit": limit,
        },
      );


      final List products =
          response.data["products"];


      return products
          .map((e) => ProductModel.fromJson(e))
          .toList();


    } on DioException catch (e) {

      throw Exception(
        e.message ?? "Failed to load more products",
      );

    }

  }

}