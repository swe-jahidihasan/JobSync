import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/create/presentation/manager/controller/create_controller.dart';
import 'widgets/create_job_app_bar.dart';
import 'widgets/create_job_category_dropdown.dart';
import 'widgets/create_job_form_field.dart';
import 'widgets/create_job_image_upload_box.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateController controller = Get.isRegistered<CreateController>()
        ? Get.find<CreateController>()
        : Get.put(GetIt.instance<CreateController>());

    return Scaffold(
      backgroundColor: UColors.white,
      appBar: CreateJobAppBar(
        onBackTap: controller.onBackTap,
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => CreateJobCategoryDropdown(
                  categories: controller.categories,
                  selectedCategory: controller.selectedCategory.value,
                  onChanged: controller.onCategoryChanged,
                ),
              ),
              16.verticalSpace,
              const CreateFieldLabel(text: 'Job Title'),
              8.verticalSpace,
              CreateFormInput(
                controller: controller.titleController,
                hintText: 'e.g, Fix Kitchen sink leakage',
              ),
              16.verticalSpace,
              const CreateFieldLabel(text: 'Job Description'),
              8.verticalSpace,
              CreateFormInput(
                controller: controller.descriptionController,
                hintText: 'Describe the work in detail...',
                minLines: 4,
                maxLines: 5,
              ),
              16.verticalSpace,
              const CreateFieldLabel(text: 'Job Location'),
              8.verticalSpace,
              CreateFormInput(
                controller: controller.addressController,
                hintText: 'Street address',
                prefixIcon: Icon(
                  Icons.location_on_outlined,
                  color: const Color(0xFF9CA3AF),
                  size: 18.spMin,
                ),
              ),
              10.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: CreateFormInput(
                      controller: controller.latitudeController,
                      hintText: 'Lattitude',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                    child: CreateFormInput(
                      controller: controller.longitudeController,
                      hintText: 'longitude',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              16.verticalSpace,
              const CreateJobImageUploadBox(),
              16.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CreateFieldLabel(text: 'Preferred Date'),
                        8.verticalSpace,
                        CreateFormInput(
                          controller: controller.dateController,
                          hintText: 'mm/dd/yyyy',
                          readOnly: true,
                          onTap: () => controller.onPickDate(context),
                          prefixIcon: Icon(
                            Icons.calendar_today_outlined,
                            color: const Color(0xFF9CA3AF),
                            size: 16.spMin,
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CreateFieldLabel(text: 'Preferred Time'),
                        8.verticalSpace,
                        CreateFormInput(
                          controller: controller.timeController,
                          hintText: '09: 00 AM',
                          readOnly: true,
                          onTap: () => controller.onPickTime(context),
                          prefixIcon: Icon(
                            Icons.access_time_rounded,
                            color: const Color(0xFF9CA3AF),
                            size: 17.spMin,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              16.verticalSpace,
              const CreateFieldLabel(text: 'Budget'),
              8.verticalSpace,
              CreateFormInput(
                controller: controller.budgetController,
                hintText: 'Enter your budget',
                keyboardType: TextInputType.number,
                prefixIcon: Icon(
                  Icons.attach_money_rounded,
                  color: const Color(0xFF9CA3AF),
                  size: 18.spMin,
                ),
              ),
              24.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44.h,
                      child: OutlinedButton(
                        onPressed: controller.onCancel,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: UColors.white,
                          foregroundColor: UColors.textDark,
                          side: const BorderSide(
                            color: Color(0xFFD1D5DB),
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          'Cancel',
                          style: context.tt.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 13.spMin,
                            color: UColors.textDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                  12.horizontalSpace,
                  Expanded(
                    child: SizedBox(
                      height: 44.h,
                      child: ElevatedButton(
                        onPressed: controller.onCreateJobRequest,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: UColors.primary,
                          foregroundColor: UColors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          'Create Job Request',
                          style: context.tt.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 13.spMin,
                            color: UColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
