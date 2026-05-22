class HouseModel {
  final String house;
  final String founder;
  final String emoji;
  final Map<String, dynamic> raw;

  HouseModel({
    required this.house,
    required this.founder,
    required this.emoji,
    required this.raw,
  });

  factory HouseModel.fromJson(Map<String, dynamic> json) {
    return HouseModel(
      house: json['house']?.toString() ?? json['name']?.toString() ?? 'Unknown House',
      founder: json['founder']?.toString() ?? 'Unknown Founder',
      emoji: json['emoji']?.toString() ?? '??',
      raw: json,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'house': house,
      'founder': founder,
      'emoji': emoji,
      'raw': raw,
    };
  }

  factory HouseModel.fromMap(Map data) {
    return HouseModel(
      house: data['house']?.toString() ?? 'Unknown House',
      founder: data['founder']?.toString() ?? 'Unknown Founder',
      emoji: data['emoji']?.toString() ?? '??',
      raw: Map<String, dynamic>.from(data['raw'] ?? {}),
    );
  }
}
