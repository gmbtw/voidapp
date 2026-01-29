import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SearchApiScreen extends StatefulWidget {
  const SearchApiScreen({super.key});

  @override
  State<SearchApiScreen> createState() => _SearchApiScreenState();
}

class _SearchApiScreenState extends State<SearchApiScreen> {
  final TextEditingController _searchController = TextEditingController();
  Future<List<String>>? futureResults;

  Future<List<String>> fetchUsers(String query) async {
    final response = await http.get(Uri.parse('https://dummyjson.com/users/search?q=$query'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final users = data['users'] as List;
      return users.map((u) => u['firstName'] as String).toList();
    } else {
      throw Exception('Ошибка поиска пользователей');
    }
  }

  void search() {
    setState(() {
      futureResults = fetchUsers(_searchController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Поиск пользователя',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: search,
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => search(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: futureResults == null
                  ? const Center(child: Text('Введите имя и нажмите поиск'))
                  : FutureBuilder<List<String>>(
                future: futureResults,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('${snapshot.error}'));
                  } else if (snapshot.hasData && snapshot.data!.isEmpty) {
                    return const Center(child: Text('Ничего не найдено'));
                  }
                  final users = snapshot.data!;
                  return ListView.separated(
                    itemCount: users.length,
                    separatorBuilder: (_, __) => const Divider(color: Colors.grey),
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(users[index]),
                        leading: const Icon(Icons.person),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
