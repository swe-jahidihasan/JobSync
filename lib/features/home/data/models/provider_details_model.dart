import 'service_provider_model.dart';

class ProviderDetailsModel {
  final String id;
  final ServiceProviderModel provider;
  final String hourlyRate;

  const ProviderDetailsModel({
    required this.id,
    required this.provider,
    required this.hourlyRate,
  });
}
