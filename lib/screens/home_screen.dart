import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../models/post.dart';

class HomeScreen extends StatelessWidget {
  final bool hideReactions;
  final List<Post> posts;
  final String currentUsername;

  const HomeScreen({
    super.key,
    required this.hideReactions,
    required this.posts,
    required this.currentUsername,
  });

  String _formatTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inSeconds < 60) return 'только что';
    if (difference.inMinutes < 60) return '${difference.inMinutes} мин. назад';
    if (difference.inHours < 24) return '${difference.inHours} ч. назад';
    return '${difference.inDays} дн. назад';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'VOID',
                  style: TextStyle(
                    fontSize: 22,
                    letterSpacing: 4,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                if (hideReactions)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Реакции скрыты',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: posts.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit_note, size: 60, color: Colors.grey.shade700),
                  const SizedBox(height: 16),
                  Text('Пока нет постов', style: TextStyle(color: Colors.grey.shade500, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text('Создайте первый пост!', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Column(
                  children: [
                    PostCard(
                      username: post.username,
                      text: post.text,
                      timeAgo: _formatTimeAgo(post.timestamp),
                      showReactions: !hideReactions,
                      isCurrentUser: post.username == currentUsername,
                    ),
                    if (index < posts.length - 1) const SizedBox(height: 24),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
