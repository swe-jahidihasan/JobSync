import 'category_item_model.dart';

class ServiceCategoryGroupModel {
  final String id;
  final String title;
  final List<CategoryItemModel> items;

  const ServiceCategoryGroupModel({
    required this.id,
    required this.title,
    required this.items,
  });
}
