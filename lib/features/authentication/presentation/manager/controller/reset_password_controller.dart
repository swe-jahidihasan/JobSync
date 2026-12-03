import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import '../../../domain/usecases/authentication_usecase.dart';

class ResetPasswordController extends GetxController {
  final AuthenticationUseCase useCase;

  ResetPasswordController(this.useCase);

  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final RxBool isNewPasswordHidden = true.obs;
  final RxBool isConfirmPasswordHidden = true.obs;

  void toggleNewPasswordVisibility() {
    isNewPasswordHidden.value = !isNewPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  void onContinue() {
    // Navigate to Sign In screen upon resetting password
    AppRouter.goNamed(RoutePath.signInScreen);
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
