import 'package:flutter/material.dart';
import 'package:news_app/core/utils/assets_manager.dart';
import 'package:news_app/core/utils/colors_manager.dart';
import 'package:news_app/presentation/screens/home/home_drawer/home_drawer.dart';
import 'package:news_app/presentation/screens/home/tabs/categories/categories.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/core/providers/news_provider.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/routes_manager.dart';
import '../settings_screen.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late SettingsProvider settingsProvider;
  late NewsProvider newsProvider;
  Widget selectedWidget = Categories();

  @override
  void initState() {
    super.initState();
    settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
    newsProvider = Provider.of<NewsProvider>(context, listen: false);
    
    // Fetch initial news
    _fetchNews();
  }

  void _fetchNews() {
    final category = settingsProvider.defaultCategory;
    final language = settingsProvider.language;
    newsProvider.fetchNews(
      category: category,
      language: language,
    );
  }

  void refreshNews() {
    // Fetch news with current settings
    _fetchNews();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث الأخبار بنجاح!')),
    );

     newsProvider.fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: ColorsManager.white,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(AssetsManager.bgPattern),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('News App'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: refreshNews,
            ),
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () {
                Navigator.pushNamed(context, RoutesManager.settings);
              },
            ),
          ],
        ),
        drawer: HomeDrawer(
          onMenuItemClicked: onMenuItemClicked,
        ),
        body: selectedWidget,
      ),
    );
  }

  void onMenuItemClicked(MenuItem item) {
    switch (item) {
      case MenuItem.categories:
        selectedWidget = Categories();
        break;
      case MenuItem.settings:
        selectedWidget = const SettingsScreen();
        break;
    }
    Navigator.pop(context);
    setState(() {});
  }
}
