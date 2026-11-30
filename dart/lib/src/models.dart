/// Response models for the Syllable Counter API.

/// API Response wrapper.
class SyllablecounterResponse {
  final String status;
  final dynamic error;
  final SyllablecounterData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SyllablecounterResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SyllablecounterResponse.fromJson(Map<String, dynamic> json) => SyllablecounterResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SyllablecounterData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Syllable Counter API.

class SyllablecounterData {
  String? text;
  num? totalSyllables;
  num? wordCount;
  num? averageSyllablesPerWord;
  List<SyllablecounterDataWordsItem>? words;

  SyllablecounterData({
    this.text,
    this.totalSyllables,
    this.wordCount,
    this.averageSyllablesPerWord,
    this.words,
  });

  factory SyllablecounterData.fromJson(Map<String, dynamic> json) => SyllablecounterData(
      text: json['text'],
      totalSyllables: json['total_syllables'],
      wordCount: json['word_count'],
      averageSyllablesPerWord: json['average_syllables_per_word'],
      words: (json['words'] as List?)?.map((e) => SyllablecounterDataWordsItem.fromJson(e)).toList(),
    );
}

class SyllablecounterDataWordsItem {
  String? word;
  num? syllables;

  SyllablecounterDataWordsItem({
    this.word,
    this.syllables,
  });

  factory SyllablecounterDataWordsItem.fromJson(Map<String, dynamic> json) => SyllablecounterDataWordsItem(
      word: json['word'],
      syllables: json['syllables'],
    );
}

class SyllablecounterRequest {
  String text;

  SyllablecounterRequest({
    required this.text,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
    };
}
