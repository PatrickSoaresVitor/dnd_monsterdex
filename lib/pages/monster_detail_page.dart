import 'package:flutter/material.dart';

import '../models/monster_model.dart';
import '../services/api_service.dart';

class MonsterDetailPage extends StatefulWidget {
  final String index;

  const MonsterDetailPage({
    super.key,
    required this.index,
  });

  @override
  State<MonsterDetailPage> createState() => _MonsterDetailPageState();
}

class _MonsterDetailPageState extends State<MonsterDetailPage> {
  final apiService = ApiService();

  MonsterDetail? monster;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadMonsterDetail();
  }

  Future<void> loadMonsterDetail() async {
    try {
      final result = await apiService.getMonsterDetail(widget.index);

      setState(() {
        monster = result;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  Widget infoCard(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = monster != null && monster!.image.isNotEmpty
        ? 'https://www.dnd5eapi.co${monster!.image}'
        : '';

    return Scaffold(
      backgroundColor: const Color(0xff101014),
      appBar: AppBar(
        title: Text(monster?.name ?? 'Detalhes do monstro'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : monster == null
              ? const Center(child: Text('Erro ao carregar monstro.'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (imageUrl.isNotEmpty)
                        Image.network(
                          imageUrl,
                          height: 220,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.image_not_supported,
                            size: 90,
                          ),
                        ),
                      const SizedBox(height: 16),
                      Text(
                        monster!.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(height: 16),
                      infoCard('Tipo', monster!.type),
                      infoCard('Tamanho', monster!.size),
                      infoCard('Alinhamento', monster!.alignment),
                      infoCard('Classe de Armadura', monster!.armorClass.toString()),
                      infoCard('Pontos de Vida', monster!.hitPoints.toString()),
                      infoCard('XP', monster!.xp.toString()),
                      const SizedBox(height: 16),
                      const Text(
                        'Atributos',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      infoCard('Força', monster!.strength.toString()),
                      infoCard('Destreza', monster!.dexterity.toString()),
                      infoCard('Constituição', monster!.constitution.toString()),
                      infoCard('Inteligência', monster!.intelligence.toString()),
                      infoCard('Sabedoria', monster!.wisdom.toString()),
                      infoCard('Carisma', monster!.charisma.toString()),
                    ],
                  ),
                ),
    );
  }
}