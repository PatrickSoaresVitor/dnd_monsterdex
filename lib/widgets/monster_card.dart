import 'package:flutter/material.dart';

import '../models/monster_model.dart';
import '../pages/monster_detail_page.dart';

class MonsterCard extends StatelessWidget {
  final MonsterModel monster;

  const MonsterCard({
    super.key,
    required this.monster,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.pets, color: Colors.redAccent),
        title: Text(monster.name),
        subtitle: Text(monster.index),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MonsterDetailPage(index: monster.index),
            ),
          );
        },
      ),
    );
  }
}