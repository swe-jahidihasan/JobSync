import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/app_assets.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/routes/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  Future<void> nextPage()async{
    await Future.delayed(Duration(seconds: 3));
    AppRouter.goNamed('onboardingScreen');
  }

  @override
  void initState() {
    nextPage();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UColors.primary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(AppAssets.onboarding0,height: 120.spMin,),
                USizes.md.verticalSpace,
                Image.asset(AppAssets.trusted, height: 18.spMin),
                USizes.md.verticalSpace,
                Image.asset(AppAssets.handyman, height: 18.spMin),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
