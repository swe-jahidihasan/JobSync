import 'job_details_model.dart';
import 'service_provider_model.dart';

class ReviewSummaryModel {
  final String screenTitle;
  final String sectionTitle;
  final ServiceProviderModel provider;
  final String hourlyRate;
  final JobDetailsModel jobDetails;

  const ReviewSummaryModel({
    required this.screenTitle,
    required this.sectionTitle,
    required this.provider,
    required this.hourlyRate,
    required this.jobDetails,
  });
}
