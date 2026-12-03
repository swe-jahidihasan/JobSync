import 'package:dio/dio.dart';
import '../models/notification_model.dart';

abstract class NotificationDataSource {
  // TODO: Define Data Source methods here
  // Future<List<NotificationModel>> getUsers();
}

class NotificationDataSourceImplement implements NotificationDataSource {
  final Dio dio;

  NotificationDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<NotificationModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => NotificationModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
