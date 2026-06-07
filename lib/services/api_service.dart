import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  Future<Map<String, dynamic>> getRecipes() async {
    final response =
    await dio.get('https://dummyjson.com/recipes');

    return response.data;
  }

  Future<Map<String, dynamic>> getRecipe(int id) async {
    final response =
    await dio.get('https://dummyjson.com/recipes/$id');

    return response.data;
  }
}