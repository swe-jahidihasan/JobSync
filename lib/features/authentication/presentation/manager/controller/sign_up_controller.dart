import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import '../../../domain/usecases/authentication_usecase.dart';

class SignUpController extends GetxController {
  final AuthenticationUseCase useCase;

  SignUpController(this.useCase);

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final RxBool isPasswordHidden = true.obs;
  final RxBool isConfirmPasswordHidden = true.obs;
  final RxBool isTermsAccepted = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
  }

  void toggleTermsAccepted(bool? value) {
    isTermsAccepted.value = value ?? false;
  }

  void onSignUp() {
    // Sign up logic - no validation check as requested
  }

  void onNavigateToSignIn() {
    AppRouter.pushNamed(RoutePath.signInScreen);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}

