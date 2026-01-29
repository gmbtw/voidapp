import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'screens/home_screen.dart';
import 'screens/create_post_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'theme.dart';
import 'models/post.dart';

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
    Post(username: 'ghost_user', text: 'Иногда тишина говорит больше.', timestamp: DateTime.now().subtract(const Duration(hours: 2))),
    Post(username: 'void.exe', text: 'Никто не знает, что будет завтра.', timestamp: DateTime.now().subtract(const Duration(hours: 1))),
  ];

  void _updateProfileInfo(String username, String bio) => setState(() {
    _username = username;
    _bio = bio;
  });

  void _updateProfileImage(File? image) => setState(() {
    _profileImage = image;
  });

  void _updateSettings({bool? darkTheme, bool? privateProfile, bool? hideReactions}) => setState(() {
    _isDarkTheme = darkTheme ?? _isDarkTheme;
    _isPrivateProfile = privateProfile ?? _isPrivateProfile;
    _hideReactions = hideReactions ?? _hideReactions;
  });

  void _addPost(String text) {
    if (text.trim().isNotEmpty) {
      setState(() {
        _posts.insert(0, Post(username: _username, text: text, timestamp: DateTime.now()));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _isDarkTheme ? darkTheme : lightTheme,
      home: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            HomeScreen(hideReactions: _hideReactions, posts: _posts, currentUsername: _username),
            CreatePostScreen(onPostCreated: _addPost, currentUsername: _username),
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
    );
  }
}
