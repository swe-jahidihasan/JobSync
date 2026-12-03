import 'package:flutter/material.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class SignInTitle extends StatelessWidget {
  const SignInTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Glad to meet you again!',
        style: context.tt.headlineMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}

