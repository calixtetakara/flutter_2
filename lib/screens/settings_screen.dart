// lib/screens/settings_screen.dart

import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback toggleTheme;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⚙️ Paramètres'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: Icon(
                isDarkMode ? Icons.nightlight_round : Icons.light_mode,
                color: isDarkMode ? Colors.amber : Colors.orange,
              ),
              title: Text(
                isDarkMode ? 'Mode sombre' : 'Mode clair',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: Switch(
                value: isDarkMode,
                onChanged: (_) => toggleTheme(),
                activeColor: Colors.deepPurple,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.info_outline, color: Colors.deepPurple),
                  title: Text('Application'),
                  subtitle: Text('Music App'),
                  trailing: Text('v1.0.0'),
                ),
                const Divider(),
                const ListTile(
                  leading: Icon(Icons.code, color: Colors.deepPurple),
                  title: Text('Développé avec'),
                  subtitle: Text('Flutter'),
                  trailing: Icon(Icons.favorite, color: Colors.red),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.album, color: Colors.deepPurple),
                  title: const Text('Albums'),
                  subtitle: Text('${_getAlbumCount()} albums'),
                  trailing: const Icon(Icons.music_note),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info, color: Colors.deepPurple),
              title: const Text('À propos'),
              onTap: () => _showAboutDialog(context),
            ),
          ),
        ],
      ),
    );
  }

  int _getAlbumCount() {
    // On retourne le nombre d'albums (à adapter plus tard)
    return 5;
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('🎵 Music App'),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.album,
                size: 60,
                color: Colors.deepPurple,
              ),
              SizedBox(height: 12),
              Text(
                'Version 1.0.0',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Une application de gestion d\'albums musicaux.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }
}