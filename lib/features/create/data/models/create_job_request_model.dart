class CreateJobRequestModel {
  final String category;
  final String title;
  final String description;
  final String streetAddress;
  final String latitude;
  final String longitude;
  final String preferredDate;
  final String preferredTime;
  final String budget;

  const CreateJobRequestModel({
    this.category = 'Plumber',
    this.title = '',
    this.description = '',
    this.streetAddress = '',
    this.latitude = '',
    this.longitude = '',
    this.preferredDate = '',
    this.preferredTime = '',
    this.budget = '',
  });
}
