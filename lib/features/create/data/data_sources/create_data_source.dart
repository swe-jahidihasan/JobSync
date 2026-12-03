import 'package:dio/dio.dart';
import '../models/create_model.dart';

abstract class CreateDataSource {
  // TODO: Define Data Source methods here
  // Future<List<CreateModel>> getUsers();
}

class CreateDataSourceImplement implements CreateDataSource {
  final Dio dio;

  CreateDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<CreateModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => CreateModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
