import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'screens/home_screen.dart';
import 'screens/create_post_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'theme.dart';
import 'models/post.dart';
import 'services/support_service.dart';

void main() {
  runApp(const VoidApp());
}

class VoidApp extends StatefulWidget {
  const VoidApp({super.key});

  @override
  State<VoidApp> createState() => _VoidAppState();
}

class _VoidAppState extends State<VoidApp> {
  int _index = 0;
  File? _profileImage;
  String _username = 'username';
  String _bio = 'Краткое био';
  bool _isDarkTheme = true;
  bool _isPrivateProfile = false;
  bool _hideReactions = false;

  final List<Post> _posts = [
    Post(
        username: 'ghost_user',
        text: 'Иногда тишина говорит больше.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2))),
    Post(
        username: 'void.exe',
        text: 'Никто не знает, что будет завтра.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1))),
  ];

  void _updateProfileInfo(String username, String bio) => setState(() {
    _username = username;
    _bio = bio;
  });

  void _updateProfileImage(File? image) => setState(() {
    _profileImage = image;
  });

  void _updateSettings(
      {bool? darkTheme, bool? privateProfile, bool? hideReactions}) =>
      setState(() {
        _isDarkTheme = darkTheme ?? _isDarkTheme;
        _isPrivateProfile = privateProfile ?? _isPrivateProfile;
        _hideReactions = hideReactions ?? _hideReactions;
      });

  void _addPost(String text) {
    if (text.trim().isNotEmpty) {
      setState(() {
        _posts.insert(
            0, Post(username: _username, text: text, timestamp: DateTime.now()));
      });
    }
  }

  // 🔹 Функция открытия техподдержки
  void _openSupport(BuildContext context) {
    final controller = TextEditingController();
    bool sending = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade700,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'ТЕХ ПОДДЕРЖКА',
                    style: TextStyle(letterSpacing: 3, fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'От: $_username',
                    style: TextStyle(color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: controller,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Напиши проблему или вопрос...',
                      filled: true,
                      fillColor: Colors.grey.shade900,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: sending
                          ? null
                          : () async {
                        if (controller.text.trim().length < 5) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content:
                                Text('Сообщение слишком короткое')),
                          );
                          return;
                        }

                        setState(() => sending = true);

                        final ok = await SupportService.sendMessage(
                          username: _username,
                          message: controller.text.trim(),
                        );

                        setState(() => sending = false);

                        if (ok) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                              Text('Сообщение отправлено ✅'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
                      child: sending
                          ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                          : const Text('ОТПРАВИТЬ'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkTheme ? darkTheme : lightTheme,
      home: Stack(
        children: [
          Scaffold(
            body: IndexedStack(
              index: _index,
              children: [
                HomeScreen(
                    hideReactions: _hideReactions,
                    posts: _posts,
                    currentUsername: _username),
                CreatePostScreen(
                    onPostCreated: _addPost, currentUsername: _username),
                ProfileScreen(
                  profileImage: _profileImage,
                  username: _username,
                  bio: _bio,
                  onUpdateProfile: _updateProfileInfo,
                  onUpdateImage: _updateProfileImage,
                ),
                SettingsScreen(
                  isDarkTheme: _isDarkTheme,
                  isPrivateProfile: _isPrivateProfile,
                  hideReactions: _hideReactions,
                  onSettingsChanged: _updateSettings,
                ),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _index,
              onTap: (i) => setState(() => _index = i),
              backgroundColor: _isDarkTheme ? Colors.black : Colors.white,
              selectedItemColor: _isDarkTheme ? Colors.white : Colors.black,
              unselectedItemColor: Colors.grey,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
                BottomNavigationBarItem(icon: Icon(Icons.add), label: ''),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
                BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
              ],
            ),
          ),

          // 🔹 Плавающая кнопка поддержки
          Positioned(
            top: 40,
            right: 16,
            child: FloatingActionButton(
              heroTag: 'supportBtn',
              backgroundColor: Colors.grey.shade800,
              onPressed: () => _openSupport(context),
              child: const Icon(Icons.support_agent),
            ),
          ),
        ],
      ),
    );
  }
}
