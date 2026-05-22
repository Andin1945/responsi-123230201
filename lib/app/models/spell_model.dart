class SpellModel {
  final String name;
  final String use;
  final Map<String, dynamic> raw;

  SpellModel({
    required this.name,
    required this.use,
    required this.raw,
  });

  factory SpellModel.fromJson(Map<String, dynamic> json) {
    return SpellModel(
      name: json['spell']?.toString() ?? json['name']?.toString() ?? 'Unknown Spell',
      use: json['use']?.toString() ?? json['description']?.toString() ?? 'No description',
      raw: json,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'use': use,
      'raw': raw,
    };
  }

  factory SpellModel.fromMap(Map data) {
    return SpellModel(
      name: data['name']?.toString() ?? 'Unknown Spell',
      use: data['use']?.toString() ?? 'No description',
      raw: Map<String, dynamic>.from(data['raw'] ?? {}),
    );
  }
}
