import 'package:dio/dio.dart';
import '../models/location_model.dart';

abstract class LocationDataSource {
  // TODO: Define Data Source methods here
  // Future<List<LocationModel>> getUsers();
}

class LocationDataSourceImplement implements LocationDataSource {
  final Dio dio;

  LocationDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<LocationModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => LocationModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
