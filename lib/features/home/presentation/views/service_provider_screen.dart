import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'widgets/service_provider_app_bar.dart';
import 'widgets/service_provider_grid.dart';

class ServiceProviderScreen extends StatelessWidget {
  const ServiceProviderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller =
        Get.put(GetIt.instance<HomeController>());

    return Scaffold(
      backgroundColor: UColors.white,
      appBar: ServiceProviderAppBar(
        onBackTap: controller.onServiceProviderBackTap,
      ),
      body: SafeArea(
        child: ServiceProviderGrid(
          controller: controller,
        ),
      ),
    );
  }
}
