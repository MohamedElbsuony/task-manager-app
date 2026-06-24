  String? resolveLabel(dynamic value) {
    if (value == null) return null;

    if (value is String) return value;

    if (value is Map && value.containsKey('name')) {
      return value['name']?.toString();
    }

    return null;
  }

  String getAbbreviation(String? text) {
    if (text == null || text.isEmpty) return 'NA';

    final cleanedText = text.replaceAll(RegExp(r'[^a-zA-Z ]'), '');

    final words = cleanedText.trim().split(RegExp(r'\s+'));

    if (words.length > 1) {
      final first = words[0].isNotEmpty ? words[0][0] : '';
      final second = words[1].isNotEmpty ? words[1][0] : '';
      return (first + second).toUpperCase();
    }

    final length = text.length < 2 ? text.length : 2;
    return text.substring(0, length).toUpperCase();
  }