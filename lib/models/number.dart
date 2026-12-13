import 'dart:convert';

class Number {
  final String text;
  final int number;
  final bool found;
  final String type;

  const Number({
    required this.text,
    required this.number,
    required this.found,
    required this.type,
  });

  factory Number.fromJson(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    return Number(
      text: json['text'] as String? ?? '',
      number: (json['number'] as num?)?.toInt() ?? 0,
      found: json['found'] as bool? ?? false,
      type: json['type'] as String? ?? 'trivia',
    );
  }

  factory Number.fromMap(Map<String, dynamic> json) {
    return Number(
      text: json['text'] as String? ?? '',
      number: (json['number'] as num?)?.toInt() ?? 0,
      found: json['found'] as bool? ?? false,
      type: json['type'] as String? ?? 'trivia',
    );
  }
}
