class NewsModels {
  String title;
  String imageUrl;
  String author;

  NewsModels({
    required this.title,
    required this.imageUrl,
    required this.author,
  });

  factory NewsModels.fromJson(Map<String, dynamic> json) {
    return NewsModels(
      title: json['title'] ?? '',
      imageUrl: json['urlToImage'] ?? 'unknown',
      author: json['author'] ?? '',
    );
  }
}
