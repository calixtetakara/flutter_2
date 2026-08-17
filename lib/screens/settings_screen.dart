// lib/screens/settings_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
          onPressed: () {
            // ⭐ CORRIGÉ : Utiliser go('/') au lieu de pop()
            context.go('/');
          },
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
                size: 30,
              ),
              title: Text(
                isDarkMode ? '🌙 Mode sombre' : '☀️ Mode clair',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                isDarkMode 
                  ? 'L\'application est en mode sombre' 
                  : 'L\'application est en mode clair',
                style: TextStyle(
                  color: Colors.grey[600],
                ),
              ),
              trailing: Switch(
                value: isDarkMode,
                onChanged: (_) => toggleTheme(),
                activeColor: Colors.deepPurple,
                activeTrackColor: Colors.deepPurple[200],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '🎨 Aperçu du thème',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isDarkMode ? Colors.grey[600]! : Colors.grey[300]!,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.album,
                          color: isDarkMode ? Colors.white : Colors.deepPurple,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Album exemple',
                          style: TextStyle(
                            color: isDarkMode ? Colors.white : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info, color: Colors.deepPurple),
              title: const Text('À propos'),
              onTap: () => _showAboutDialog(context),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          ),
        ],
      ),
    );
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