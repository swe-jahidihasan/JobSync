import 'package:dio/dio.dart';
import '../models/onboarding_model.dart';

abstract class OnboardingDataSource {
  // TODO: Define Data Source methods here
  // Future<List<OnboardingModel>> getUsers();
}

class OnboardingDataSourceImplement implements OnboardingDataSource {
  final Dio dio;

  OnboardingDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<OnboardingModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => OnboardingModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
