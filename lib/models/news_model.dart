class NewsResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<Article> results;

  NewsResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      count: json['count'] ?? 0,
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List)
          .map((item) => Article.fromJson(item))
          .toList(),
    );
  }
}

class Article {
  final int id;
  final String title;
  final List<Author> authors;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;
  final String updatedAt;
  final bool featured;

  Article({
    required this.id,
    required this.title,
    required this.authors,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
    required this.updatedAt,
    required this.featured,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      authors: (json['authors'] as List)
          .map((item) => Author.fromJson(item))
          .toList(),
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      newsSite: json['news_site'] ?? '',
      summary: json['summary'] ?? '',
      publishedAt: json['published_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      featured: json['featured'] ?? false,
    );
  }
}

class Author {
  final String name;
  final dynamic socials;

  Author({
    required this.name,
    this.socials,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      name: json['name'] ?? '',
      socials: json['socials'],
    );
  }
}