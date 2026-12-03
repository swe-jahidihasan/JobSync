import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class NotificationUseCase {
  final NotificationRepository repository;

  NotificationUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<NotificationEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
