import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/settings_provider.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const List<String> categories = [
    'general',
    'sports',
    'politics',
    'business',
    'technology',
    'entertainment',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Language Selector
          ListTile(
            title: const Text('Language'),
            subtitle: Text(context.watch<SettingsProvider>().language.toUpperCase()),
            trailing: DropdownButton<String>(
              value: context.watch<SettingsProvider>().language,
              items: const [
                DropdownMenuItem(value: 'en', child: Text('English')),
                DropdownMenuItem(value: 'ar', child: Text('Arabic')),
              ],
              onChanged: (value) {
                if (value != null) {
                  context.read<SettingsProvider>().setLanguage(value);
                }
              },
            ),
          ),

          // Theme Toggle
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: context.watch<SettingsProvider>().themeMode == ThemeMode.dark,
            onChanged: (value) {
              final provider = context.read<SettingsProvider>();
              provider.setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
            },
          ),


          ListTile(
            title: const Text('Default News Category'),
            subtitle: Text(context.watch<SettingsProvider>().defaultCategory),
            trailing: DropdownButton<String>(
              value: context.watch<SettingsProvider>().defaultCategory,
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  context.read<SettingsProvider>().setDefaultCategory(value);
                }
              },
            ),
          ),

          // Manual Refresh
          ListTile(
            title: const Text('Refresh News'),
            trailing: const Icon(Icons.refresh),
            onTap: () {

            },
          ),

          // About Section
          const AboutListTile(
            icon: Icon(Icons.info),
            applicationName: 'News App',
            applicationVersion: '1.0.0',
            applicationLegalese: '© 2025 Your Company',
            applicationIcon: Icon(Icons.newspaper),
          ),

          // Share Button
          ListTile(
            title: const Text('Share App'),
            trailing: const Icon(Icons.share),
            onTap: () async {
              await Share.share(
                'Check out this amazing news app! Download it now!',
                subject: 'News App',
              );
            },
          ),
        ],
      ),
    );
  }
}
