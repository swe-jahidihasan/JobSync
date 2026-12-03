import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';
import '../../../domain/usecases/authentication_usecase.dart';

class VerifyController extends GetxController {
  final AuthenticationUseCase useCase;

  VerifyController(this.useCase);

  static const int otpLength = 6;

  final List<TextEditingController> otpControllers = List.generate(
    otpLength,
    (_) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(
    otpLength,
    (_) => FocusNode(),
  );

  String get otpCode => otpControllers.map((c) => c.text).join();

  void onOtpChanged(String value, int index) {
    if (value.isNotEmpty && index < otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  void onVerifyCode() {
    AppRouter.pushNamed(RoutePath.resetPasswordScreen);
  }

  void onResendCode() {
    // Resend code logic
  }

  @override
  void onClose() {
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final focusNode in focusNodes) {
      focusNode.dispose();
    }
    super.onClose();
  }
}
