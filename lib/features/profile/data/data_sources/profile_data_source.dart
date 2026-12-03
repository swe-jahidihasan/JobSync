import 'package:dio/dio.dart';
import '../models/profile_model.dart';

abstract class ProfileDataSource {
  // TODO: Define Data Source methods here
  // Future<List<ProfileModel>> getUsers();
}

class ProfileDataSourceImplement implements ProfileDataSource {
  final Dio dio;

  ProfileDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<ProfileModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => ProfileModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
