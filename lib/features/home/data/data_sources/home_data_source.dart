import 'package:dio/dio.dart';
import '../models/home_model.dart';

abstract class HomeDataSource {
  // TODO: Define Data Source methods here
  // Future<List<HomeModel>> getUsers();
}

class HomeDataSourceImplement implements HomeDataSource {
  final Dio dio;

  HomeDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<HomeModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => HomeModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
