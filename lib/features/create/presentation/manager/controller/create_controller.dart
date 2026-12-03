import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import '../../../domain/usecases/create_usecase.dart';

class CreateController extends GetxController {
  final CreateUseCase useCase;

  CreateController(this.useCase);

  final List<String> categories = const [
    'Plumber',
    'Electrician',
    'Solar',
    'Cleaning',
    'Home improvement',
    'Security',
    'Car Maintenance',
  ];

  final RxString selectedCategory = 'Plumber'.obs;

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController latitudeController = TextEditingController();
  final TextEditingController longitudeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();

  void onCategoryChanged(String? value) {
    if (value != null) {
      selectedCategory.value = value;
    }
  }

  Future<void> onPickDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      final month = picked.month.toString().padLeft(2, '0');
      final day = picked.day.toString().padLeft(2, '0');
      dateController.text = '$month/$day/${picked.year}';
    }
  }

  Future<void> onPickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null && context.mounted) {
      timeController.text = picked.format(context);
    }
  }

  void onBackTap() {
    if (AppRouter.canPop()) {
      AppRouter.pop();
    }
  }

  void onCancel() {
    titleController.clear();
    descriptionController.clear();
    addressController.clear();
    latitudeController.clear();
    longitudeController.clear();
    dateController.clear();
    timeController.clear();
    budgetController.clear();
    selectedCategory.value = categories.first;
    if (AppRouter.canPop()) {
      AppRouter.pop();
    }
  }

  void onCreateJobRequest() {
    // Handle create job request submission
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    addressController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();
    dateController.dispose();
    timeController.dispose();
    budgetController.dispose();
    super.onClose();
  }
}
