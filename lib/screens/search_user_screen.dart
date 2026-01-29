import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user.dart';

class SearchUserScreen extends StatefulWidget {
  const SearchUserScreen({super.key});

  @override
  State<SearchUserScreen> createState() => _SearchUserScreenState();
}

class _SearchUserScreenState extends State<SearchUserScreen> {
  final TextEditingController _searchController = TextEditingController();
  Future<User>? futureUser;

  Future<User> fetchUser(String query) async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/users/search?q=$query'),
    );
    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Ошибка поиска пользователя');
    }
  }

  void searchUser() {
    setState(() {
      futureUser = fetchUser(_searchController.text);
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
                labelText: 'Введите имя пользователя',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: searchUser,
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => searchUser(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<User>(
                future: futureUser,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasData) {
                    return Center(child: Text('Найден пользователь: ${snapshot.data!.firstName}'));
                  } else if (snapshot.hasError) {
                    return Center(child: Text('${snapshot.error}'));
                  }
                  return const Center(child: Text('Введите имя для поиска'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
