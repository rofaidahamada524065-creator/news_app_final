class NewsModel {
  final List<News> news;

  new({required this.news});
  factory NewsModel.fromjson(Map json) {
    final templist = json["articles"]
        .map<News>(
          (item) => News(
            author: item["author"] ?? "",
            title: item["title"] ?? "",
            description: item["description"] ?? "",
            urlToImage: item["urlToImage"] ?? "",
            publishedAt: item["publishedAt"] ?? "",
            content: item["content"] ?? "",
          ),
        )
        .toList();
    return NewsModel(news: templist);
  }
}

class News {
  final String author;
  final String title;
  final String description;
  final String urlToImage;
  final String publishedAt;
  final String content;

  new({
    required this.author,
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
  });
}
