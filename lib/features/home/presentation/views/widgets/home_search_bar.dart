import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    required this.controller,
  });

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final search = controller.searchSection.value;
      return TextField(
        controller: controller.searchController,
        onChanged: controller.onSearchChanged,
        style: context.tt.bodyMedium?.copyWith(
          fontSize: 13.spMin,
          color: UColors.textDark,
        ),
        decoration: InputDecoration(
          hintText: search.hintText,
          hintStyle: context.tt.bodyMedium?.copyWith(
            color: UColors.darkGrey,
            fontSize: 13.spMin,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: const Color(0xFF3B6FE8),
            size: 22.spMin,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: UColors.primary),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 12.h,
          ),
        ),
      );
    });
  }
}
