class ReviewModel {
  final String id;
  final String reviewerName;
  final String reviewerAvatar;
  final String date;
  final double rating;
  final String comment;

  const ReviewModel({
    required this.id,
    required this.reviewerName,
    required this.reviewerAvatar,
    required this.date,
    required this.rating,
    required this.comment,
  });
}
