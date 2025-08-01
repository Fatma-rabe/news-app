import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  static const String _languageKey = 'language';
  static const String _defaultCategoryKey = 'default_category';

  ThemeMode _themeMode = ThemeMode.system;
  String _language = 'en';
  String _defaultCategory = 'general';

  ThemeMode get themeMode => _themeMode;
  String get language => _language;
  String get defaultCategory => _defaultCategory;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    final themeValue = prefs.getString(_themeKey);
    _themeMode = themeValue == 'light' 
        ? ThemeMode.light 
        : themeValue == 'dark' 
            ? ThemeMode.dark 
            : ThemeMode.system;

    _language = prefs.getString(_languageKey) ?? 'en';
    _defaultCategory = prefs.getString(_defaultCategoryKey) ?? 'general';

    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.toString().split('.').last);
    notifyListeners();
  }

  Future<void> setLanguage(String lang) async {
    _language = lang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, lang);
    notifyListeners();
  }

  Future<void> setDefaultCategory(String category) async {
    _defaultCategory = category;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_defaultCategoryKey, category);
    notifyListeners();
  }
}
