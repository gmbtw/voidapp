import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final bool isDarkTheme;
  final bool isPrivateProfile;
  final bool hideReactions;
  final Function({
  bool? darkTheme,
  bool? privateProfile,
  bool? hideReactions,
  }) onSettingsChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkTheme,
    required this.isPrivateProfile,
    required this.hideReactions,
    required this.onSettingsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'НАСТРОЙКИ',
            style: TextStyle(letterSpacing: 3, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          _buildSection('ВНЕШНИЙ ВИД'),
          SwitchListTile(
            value: isDarkTheme,
            onChanged: (value) {
              onSettingsChanged(darkTheme: value);
            },
            title: const Text('Тёмная тема'),
            activeColor: Colors.grey.shade800,
          ),
          const SizedBox(height: 24),
          _buildSection('ПРОФИЛЬ'),
          SwitchListTile(
            value: isPrivateProfile,
            onChanged: (value) {
              onSettingsChanged(privateProfile: value);
            },
            title: const Text('Приватный профиль'),
            subtitle: const Text('Только подписчики видят ваши посты'),
            activeColor: Colors.grey.shade800,
          ),
          const SizedBox(height: 24),
          _buildSection('ЛЕНТА'),
          SwitchListTile(
            value: hideReactions,
            onChanged: (value) {
              onSettingsChanged(hideReactions: value);
            },
            title: const Text('Скрыть реакции'),
            subtitle: const Text('Не показывать лайки и комментарии'),
            activeColor: Colors.grey.shade800,
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ИНФОРМАЦИЯ',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 12, letterSpacing: 2)),
                const SizedBox(height: 8),
                Text('Приватный профиль: ${isPrivateProfile ? 'ВКЛ' : 'ВЫКЛ'}',
                    style: const TextStyle(fontSize: 14)),
                Text('Скрытие реакций: ${hideReactions ? 'ВКЛ' : 'ВЫКЛ'}',
                    style: const TextStyle(fontSize: 14)),
                Text('Тема: ${isDarkTheme ? 'Тёмная' : 'Светлая'}',
                    style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(color: Colors.grey.shade500, fontSize: 12, letterSpacing: 2),
      ),
    );
  }
}
