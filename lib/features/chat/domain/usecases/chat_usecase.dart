import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/chat_entity.dart';
import '../repositories/chat_repository.dart';

class ChatUseCase {
  final ChatRepository repository;

  ChatUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<ChatEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
