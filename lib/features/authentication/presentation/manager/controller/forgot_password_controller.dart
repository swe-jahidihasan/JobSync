import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import '../../../domain/usecases/authentication_usecase.dart';

class ForgotPasswordController extends GetxController {
  final AuthenticationUseCase useCase;

  ForgotPasswordController(this.useCase);

  final TextEditingController emailController = TextEditingController();

  void onSendCode() {
    AppRouter.pushNamed(RoutePath.verifyScreen);
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
