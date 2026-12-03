class HomeSearchModel {
  final String hintText;
  final String query;

  const HomeSearchModel({
    required this.hintText,
    this.query = '',
  });

  HomeSearchModel copyWith({
    String? hintText,
    String? query,
  }) {
    return HomeSearchModel(
      hintText: hintText ?? this.hintText,
      query: query ?? this.query,
    );
  }
}
