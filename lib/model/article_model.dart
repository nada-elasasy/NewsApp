class ArticleModel {
final  String? image;
  final String? title;
  final String? subtitle;

  ArticleModel({
    this.image,
    this.title,
    this.subtitle,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      image: json['urlToImage'],
      title: json['title'],
      subtitle: json['description'],
    );
  }
}

class Source {
  final String? id;
  final String? name;

  Source({this.id, this.name});
}
