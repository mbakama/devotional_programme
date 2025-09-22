class VerseOfDay {
  final String date;
  final String formattedDate;
  final String title;
  final String verse;
  final String reference;
  final String? author;
  final String period;

  VerseOfDay({
    required this.date,
    required this.formattedDate,
    required this.title,
    required this.verse,
    required this.reference,
    this.author,
    required this.period,
  });

  factory VerseOfDay.fromJson(Map<String, dynamic> json) {
    return VerseOfDay(
      date: json['date'] as String,
      formattedDate: json['formatted_date'] as String,
      title: json['title'] as String,
      verse: json['verse'] as String,
      reference: json['reference'] as String,
      author: json['author'] as String?,
      period: json['period'] as String,
    );
  }
}
