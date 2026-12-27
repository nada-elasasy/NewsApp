class CategoryModel {
  /// Value sent to NewsAPI.
  final String id;

  const CategoryModel(this.id);

  String get title => '${id[0].toUpperCase()}${id.substring(1)}';
}
