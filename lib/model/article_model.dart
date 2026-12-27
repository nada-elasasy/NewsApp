class ArticleModel {
  final String? image;
  final String? title;
  final String? subtitle;
  final String? url;

  ArticleModel({this.image, this.title, this.subtitle, this.url});

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      image: json['urlToImage'],
      title: json['title'],
      subtitle: json['description'],
      url: json['url'],
    );
  }
}
