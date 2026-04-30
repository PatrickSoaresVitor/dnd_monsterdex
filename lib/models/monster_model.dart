class MonsterModel {
  final String index;
  final String name;
  final String url;

  MonsterModel({
    required this.index,
    required this.name,
    required this.url,
  });

  factory MonsterModel.fromJson(Map<String, dynamic> json) {
    return MonsterModel(
      index: json['index'] ?? '',
      name: json['name'] ?? '',
      url: json['url'] ?? '',
    );
  }
}

class MonsterDetail {
  final String name;
  final String size;
  final String type;
  final String alignment;
  final int armorClass;
  final int hitPoints;
  final int xp;
  final int strength;
  final int dexterity;
  final int constitution;
  final int intelligence;
  final int wisdom;
  final int charisma;
  final String image;

  MonsterDetail({
    required this.name,
    required this.size,
    required this.type,
    required this.alignment,
    required this.armorClass,
    required this.hitPoints,
    required this.xp,
    required this.strength,
    required this.dexterity,
    required this.constitution,
    required this.intelligence,
    required this.wisdom,
    required this.charisma,
    required this.image,
  });

  factory MonsterDetail.fromJson(Map<String, dynamic> json) {
    int armor = 0;

    if (json['armor_class'] is List && json['armor_class'].isNotEmpty) {
      armor = json['armor_class'][0]['value'] ?? 0;
    }

    return MonsterDetail(
      name: json['name'] ?? '',
      size: json['size'] ?? '',
      type: json['type'] ?? '',
      alignment: json['alignment'] ?? '',
      armorClass: armor,
      hitPoints: json['hit_points'] ?? 0,
      xp: json['xp'] ?? 0,
      strength: json['strength'] ?? 0,
      dexterity: json['dexterity'] ?? 0,
      constitution: json['constitution'] ?? 0,
      intelligence: json['intelligence'] ?? 0,
      wisdom: json['wisdom'] ?? 0,
      charisma: json['charisma'] ?? 0,
      image: json['image'] ?? '',
    );
  }
}