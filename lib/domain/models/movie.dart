class Movie {
  final String title;
  final int episodeId;
  final String openingCrawl;
  final String director;
  final String producer;
  final String releaseDate;
  final String url;

  Movie({
    required this.title,
    required this.episodeId,
    required this.openingCrawl,
    required this.director,
    required this.producer,
    required this.releaseDate,
    required this.url,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? '',
      episodeId: json['episode_id'] ?? 0,
      openingCrawl: json['opening_crawl'] ?? '',
      director: json['director'] ?? '',
      producer: json['producer'] ?? '',
      releaseDate: json['release_date'] ?? '',
      url: json['url'] ?? '',
    );
  }

  String get id {
    final uri = Uri.parse(url);
    final segments = uri.pathSegments;
    return segments.last;
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'episode_id': episodeId,
      'opening_crawl': openingCrawl,
      'director': director,
      'producer': producer,
      'release_date': releaseDate,
      'url': url,
    };
  }
}