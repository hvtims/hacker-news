class HackerNewsItem {
  const HackerNewsItem({
    required this.by,
    required this.descendants,
    required this.id,
    required this.kids,
    required this.score,
    required this.time,
    required this.title,
    required this.type,
    required this.url,
    this.text,
  });

  final String by;
  final int descendants;
  final int id;
  final List<int> kids;
  final int score;
  final int time;
  final String title;
  final String type;
  final String url;
  final String? text;

  factory HackerNewsItem.fromJson(Map<String, dynamic> json) {
    return HackerNewsItem(
      by: json['by'] as String? ?? '',
      descendants: json['descendants'] as int? ?? 0,
      id: json['id'] as int? ?? 0,
      kids: List<int>.from(json['kids'] as List<dynamic>? ?? const []),
      score: json['score'] as int? ?? 0,
      time: json['time'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      type: json['type'] as String? ?? '',
      url: json['url'] as String? ?? '',
      text: json['text'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'by': by,
      'descendants': descendants,
      'id': id,
      'kids': kids,
      'score': score,
      'time': time,
      'title': title,
      'type': type,
      'url': url,
      'text': text,
    };
  }
}
