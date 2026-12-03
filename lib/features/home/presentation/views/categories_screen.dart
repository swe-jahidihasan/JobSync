import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'widgets/categories_app_bar.dart';
import 'widgets/category_group_section.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller =
        Get.put(GetIt.instance<HomeController>());

    return Scaffold(
      backgroundColor: UColors.white,
      appBar: CategoriesAppBar(
        onBackTap: controller.onCategoriesBackTap,
      ),
      body: SafeArea(
        child: Obx(
          () => ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            itemCount: controller.categoryGroups.length,
            separatorBuilder: (_, __) => 22.verticalSpace,
            itemBuilder: (context, index) {
              final group = controller.categoryGroups[index];
              return CategoryGroupSection(
                group: group,
                onItemTap: (item) => controller.onCategoryItemTap(group, item),
              );
            },
          ),
        ),
      ),
    );
  }
}
