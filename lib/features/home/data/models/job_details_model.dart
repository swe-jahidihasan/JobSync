class JobDetailsModel {
  final String id;
  final String title;
  final List<String> images;
  final String description;
  final String service;
  final String specializations;
  final String address;
  final String bookingDate;
  final String bookingHours;
  final String totalPrice;

  const JobDetailsModel({
    required this.id,
    required this.title,
    required this.images,
    required this.description,
    required this.service,
    required this.specializations,
    required this.address,
    required this.bookingDate,
    required this.bookingHours,
    required this.totalPrice,
  });
}
