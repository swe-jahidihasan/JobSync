import 'package:dio/dio.dart';
import '../models/chat_model.dart';

abstract class ChatDataSource {
  // TODO: Define Data Source methods here
  // Future<List<ChatModel>> getUsers();
}

class ChatDataSourceImplement implements ChatDataSource {
  final Dio dio;

  ChatDataSourceImplement({required this.dio});

  // TODO: Implement Data Source methods
  // @override
  // Future<List<ChatModel>> getUsers() async {
  //   final response = await dio.get('http://localhost:3000/users');
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> data = response.data;
  //     return data.map((json) => ChatModel.fromJson(json as Map<String, dynamic>)).toList();
  //   } else {
  //     throw DioException(
  //       requestOptions: response.requestOptions,
  //       response: response,
  //       type: DioExceptionType.badResponse,
  //     );
  //   }
  // }
}
