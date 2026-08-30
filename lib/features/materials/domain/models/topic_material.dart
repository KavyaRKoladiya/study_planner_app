/// Chapter/topic content. Use [pdfUrl], inline [content], or both.
class TopicMaterial {
  const TopicMaterial({
    required this.id,
    required this.title,
    this.pdfUrl,
    this.content,
  });

  final String id;
  final String title;
  final String? pdfUrl;
  final String? content;

  factory TopicMaterial.fromJson(Map<String, dynamic> json) {
    return TopicMaterial(
      id: json['id'] as String,
      title: json['title'] as String,
      pdfUrl: json['pdfUrl'] as String?,
      content: json['content'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'pdfUrl': pdfUrl,
      'content': content,
    };
  }
}
