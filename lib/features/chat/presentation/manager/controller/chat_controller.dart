import 'package:get/get.dart';
import '../../../domain/entities/chat_entity.dart';
import '../../../domain/usecases/chat_usecase.dart';

class ChatController extends GetxController {
  final ChatUseCase useCase;

  ChatController(this.useCase);

  // TODO: Add your observable variables here
  // var users = <ChatEntity>[].obs;
  // var isLoading = false.obs;
  // var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: Call initial methods here
    // fetchData();
  }

  // TODO: Add your controller methods here
  // Future<void> fetchData() async {
  //   isLoading.value = true;
  //   errorMessage.value = '';
  //
  //   final result = await useCase.getUsers(); // Update method name as needed
  //
  //   result.fold(
  //     (failure) => errorMessage.value = failure.message,
  //     (data) => users.value = data,
  //   );
  //
  //   isLoading.value = false;
  // }
}
