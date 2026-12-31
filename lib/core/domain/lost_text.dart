/// Words that could not be stored before their page was closed.
class LostText {
  const LostText({required this.title, required this.text});

  LostText.fromJson(Map<String, dynamic> json)
    : this(title: json['title'] as String, text: json['text'] as String);

  final String title;
  final String text;

  bool get isBlank => title.trim().isEmpty && text.trim().isEmpty;

  Map<String, dynamic> toJson() => {'title': title, 'text': text};
}
