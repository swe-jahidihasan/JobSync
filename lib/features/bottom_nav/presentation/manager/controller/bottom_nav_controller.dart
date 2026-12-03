import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import '../../../domain/usecases/bottom_nav_usecase.dart';
import '../../../../home/presentation/views/home_screen.dart';
import '../../../../create/presentation/views/create_screen.dart';
import '../../../../location/presentation/views/location_screen.dart';
import '../../../../chat/presentation/views/chat_screen.dart';
import '../../../../profile/presentation/views/profile_screen.dart';

class BottomNavController extends GetxController {
  final BottomNavUseCase useCase;

  BottomNavController(this.useCase);

  final RxInt selectedIndex = 0.obs;

  void changeIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> screens = const [
    HomeScreen(),
    CreateScreen(),
    LocationScreen(),
    ChatScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];
}
