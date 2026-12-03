import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import '../../../domain/usecases/authentication_usecase.dart';

class SignInController extends GetxController {
  final AuthenticationUseCase useCase;

  SignInController(this.useCase);

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isPasswordHidden = true.obs;
  final RxBool isRememberMe = true.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe(bool? value) {
    isRememberMe.value = value ?? false;
  }

  void onSignIn() {
    AppRouter.goNamed(RoutePath.bottomNavScreen);
  }

  void onForgotPassword() {
    AppRouter.pushNamed(RoutePath.forgotPasswordScreen);
  }

  void onNavigateToSignUp() {
    AppRouter.pushNamed(RoutePath.signUpScreen);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

