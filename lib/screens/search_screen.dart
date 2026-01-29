import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/user_data.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final idCtrl = TextEditingController();
  Future<UserData?>? futureUser;

  Future<UserData> fetchUser(int id) async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/users/$id'),
    );

    if (response.statusCode == 200) {
      return UserData.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      throw Exception('User not found');
    }
  }

  void search() {
    final id = int.tryParse(idCtrl.text);
    if (id != null) {
      setState(() {
        futureUser = fetchUser(id);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search User'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: idCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Enter user ID (e.g. 1)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: search,
                  child: const Text('Search'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (futureUser != null)
              FutureBuilder<UserData?>(
                future: futureUser,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text(
                      'Error: ${snapshot.error}',
                      style: const TextStyle(color: Colors.red),
                    );
                  } else if (snapshot.hasData) {
                    final u = snapshot.data!;
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ID: ${u.id}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          Text('Name: ${u.firstName} ${u.lastName}'),
                          Text('Email: ${u.email}'),
                        ],
                      ),
                    );
                  }
                  return const SizedBox();
                },
              ),
          ],
        ),
      ),
    );
  }
}
