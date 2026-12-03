import 'package:dio/dio.dart';
import '../models/bottom_nav_model.dart';

abstract class BottomNavDataSource {
  // TODO: Define Data Source methods here
  // Future<List<BottomNavModel>> getUsers();
}

class BottomNavDataSourceImplement implements BottomNavDataSource {
  final Dio dio;

  BottomNavDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<BottomNavModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => BottomNavModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
