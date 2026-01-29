import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String username;
  final String text;
  final String? timeAgo;
  final bool showReactions;
  final bool isCurrentUser;

  const PostCard({
    super.key,
    required this.username,
    required this.text,
    this.timeAgo,
    this.showReactions = true,
    this.isCurrentUser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    username,
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (isCurrentUser)
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade800,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'мой пост',
                        style: TextStyle(
                          color: Colors.blueGrey.shade300,
                          fontSize: 10,
                        ),
                      ),
                    ),
                ],
              ),
              if (timeAgo != null)
                Text(
                  timeAgo!,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          if (showReactions) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border, size: 20),
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                const Text('0', style: TextStyle(color: Colors.grey)),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.comment_outlined, size: 20),
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                const Text('0', style: TextStyle(color: Colors.grey)),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined, size: 20),
                  color: Colors.grey,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
