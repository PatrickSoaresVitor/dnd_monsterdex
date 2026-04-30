import 'package:flutter/material.dart';

import '../models/monster_model.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';
import '../widgets/monster_card.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final apiService = ApiService();
  final authService = AuthService();

  List<MonsterModel> monsters = [];
  List<MonsterModel> filteredMonsters = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadMonsters();
  }

  Future<void> loadMonsters() async {
    try {
      final result = await apiService.getMonsters();

      setState(() {
        monsters = result;
        filteredMonsters = result;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  void searchMonster(String value) {
    setState(() {
      filteredMonsters = monsters
          .where(
            (monster) =>
                monster.name.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    });
  }

  Future<void> logout() async {
    await authService.logout();

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff101014),
      appBar: AppBar(
        title: const Text('Bestiário D&D'),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    onChanged: searchMonster,
                    decoration: const InputDecoration(
                      labelText: 'Buscar monstro',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Expanded(
                  child: filteredMonsters.isEmpty
                      ? const Center(
                          child: Text('Nenhum monstro encontrado.'),
                        )
                      : ListView.builder(
                          itemCount: filteredMonsters.length,
                          itemBuilder: (context, index) {
                            return MonsterCard(
                              monster: filteredMonsters[index],
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}