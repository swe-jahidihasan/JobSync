import 'package:dio/dio.dart';
import '../models/splash_model.dart';

abstract class SplashDataSource {
  // TODO: Define Data Source methods here
  // Future<List<SplashModel>> getUsers();
}

class SplashDataSourceImplement implements SplashDataSource {
  final Dio dio;

  SplashDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<SplashModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => SplashModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
