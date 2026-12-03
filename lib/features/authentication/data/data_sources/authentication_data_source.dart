import 'package:dio/dio.dart';
import '../models/authentication_model.dart';

abstract class AuthenticationDataSource {
  // TODO: Define Data Source methods here
  // Future<List<AuthenticationModel>> getUsers();
}

class AuthenticationDataSourceImplement implements AuthenticationDataSource {
  final Dio dio;

  AuthenticationDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<AuthenticationModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => AuthenticationModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
