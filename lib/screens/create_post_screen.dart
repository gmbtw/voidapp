import 'package:flutter/material.dart';

class CreatePostScreen extends StatefulWidget {
  final Function(String) onPostCreated;
  final String currentUsername;

  const CreatePostScreen({
    super.key,
    required this.onPostCreated,
    required this.currentUsername,
  });

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _textController = TextEditingController();
  bool _isPosting = false;

  void _publishPost() {
    final text = _textController.text.trim();

    if (text.isEmpty) {
      _showMessage('Поле не может быть пустым');
      return;
    }

    if (text.length < 3) {
      _showMessage('Слишком короткий текст');
      return;
    }

    setState(() => _isPosting = true);

    Future.delayed(const Duration(milliseconds: 500), () {
      widget.onPostCreated(text);
      _textController.clear();
      _showSuccessMessage();
      setState(() => _isPosting = false);
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.grey.shade800,
      ),
    );
  }

  void _showSuccessMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Пост опубликован!'),
        backgroundColor: Colors.green.shade800,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'СОЗДАТЬ ПОСТ',
              style: TextStyle(
                letterSpacing: 3,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Публикуется как: ${widget.currentUsername}',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: TextField(
                controller: _textController,
                maxLines: null,
                maxLength: 500,
                decoration: InputDecoration(
                  hintText: 'Напиши что угодно...',
                  filled: true,
                  fillColor: Colors.grey.shade900,
                  border: const OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  counterStyle: TextStyle(color: Colors.grey.shade500),
                  hintStyle: TextStyle(color: Colors.grey.shade600),
                ),
                style: const TextStyle(fontSize: 16),
                autofocus: true,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade800,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  disabledBackgroundColor: Colors.grey.shade900,
                ),
                onPressed: _isPosting ? null : _publishPost,
                child: _isPosting
                    ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text(
                  'ОПУБЛИКОВАТЬ',
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
