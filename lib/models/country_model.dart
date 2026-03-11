class Country {
  final String code;
  final String name;
  final String emoji;
  final String capital;
  final String currency;

  Country({
    required this.code,
    required this.name,
    required this.emoji,
    required this.capital,
    required this.currency,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    final capital = _stringFromJson(json['capital']);
    final currency = _stringFromJson(json['currency']);
    return Country(
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      emoji: json['emoji'] ?? '',
      capital: capital.isEmpty ? 'No capital' : capital,
      currency: currency.isEmpty ? 'No currency' : currency,
    );
  }

  /// Convierte valor que puede ser String o `List<String>` a un solo String.
  static String _stringFromJson(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is List && value.isNotEmpty) return value.first.toString();
    return value.toString();
  }
}
