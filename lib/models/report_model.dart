class ReportResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<Report> results;

  ReportResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory ReportResponse.fromJson(Map<String, dynamic> json) {
    return ReportResponse(
      count: json['count'] ?? 0,
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List)
          .map((item) => Report.fromJson(item))
          .toList(),
    );
  }
}

class Report {
  final int id;
  final String title;
  final List<Author> authors;
  final String url;
  final String imageUrl;
  final String newsSite;
  final String summary;
  final String publishedAt;
  final String updatedAt;

  Report({
    required this.id,
    required this.title,
    required this.authors,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
    required this.updatedAt,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      authors: (json['authors'] as List?)
          ?.map((item) => Author.fromJson(item))
          .toList() ?? [],
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      newsSite: json['news_site'] ?? '',
      summary: json['summary'] ?? '',
      publishedAt: json['published_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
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