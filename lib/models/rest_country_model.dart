/// Modelo para países desde la API REST RestCountries (v3.1).
class RestCountry {
  final String code;
  final String name;
  final String emoji;
  final String capital;
  final String currency;

  RestCountry({
    required this.code,
    required this.name,
    required this.emoji,
    required this.capital,
    required this.currency,
  });

  factory RestCountry.fromJson(Map<String, dynamic> json) {
    final nameMap = json['name'] as Map<String, dynamic>?;
    final name = nameMap?['common'] as String? ?? '';
    final capitalList = json['capital'] as List<dynamic>?;
    final capital = (capitalList != null && capitalList.isNotEmpty)
        ? capitalList.first.toString()
        : 'No capital';
    final currencies = json['currencies'] as Map<String, dynamic>?;
    String currency = 'No currency';
    if (currencies != null && currencies.isNotEmpty) {
      final first = currencies.values.first as Map<String, dynamic>?;
      currency = first?['name'] as String? ?? first?['symbol'] as String? ?? 'No currency';
    }
    final cca2 = json['cca2'] as String? ?? '';
    return RestCountry(
      code: cca2,
      name: name,
      emoji: _codeToEmoji(cca2),
      capital: capital,
      currency: currency,
    );
  }

  /// Convierte código ISO (ej. US) a emoji de bandera (ej. 🇺🇸).
  static String _codeToEmoji(String code) {
    if (code.length != 2) return '🏳';
    return code
        .toUpperCase()
        .runes
        .map((r) => String.fromCharCode(r - 0x41 + 0x1F1E6))
        .join();
  }
}
