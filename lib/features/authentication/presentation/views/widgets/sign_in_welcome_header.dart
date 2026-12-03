import 'package:flutter/material.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class SignInWelcomeHeader extends StatelessWidget {
  const SignInWelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Welcome Back',
      style: context.tt.headlineMedium?.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

