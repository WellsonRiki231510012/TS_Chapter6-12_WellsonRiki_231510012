import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data_persistence_screen.dart';
import 'theme_data.dart';

class Chapter11Screen extends StatefulWidget {
  const Chapter11Screen({super.key});

  @override
  State<Chapter11Screen> createState() => _Chapter11ScreenState();
}

class _Chapter11ScreenState extends State<Chapter11Screen> {
  Ch11AppTheme _currentTheme = Ch11AppTheme.light;
  String _userName = '';
  int _visitCount = 0;
  bool _notificationsEnabled = true;
  List<String> _favoriteBooks = [];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _currentTheme = Ch11AppTheme.values[prefs.getInt('ch11_theme') ?? 0];
      _userName = prefs.getString('ch11_user_name') ?? 'Guest';
      _visitCount = prefs.getInt('ch11_visit_count') ?? 0;
      _visitCount++;
      _notificationsEnabled = prefs.getBool('ch11_notifications_enabled') ?? true;
      _favoriteBooks = prefs.getStringList('ch11_favorite_books') ?? [];
    });

    await prefs.setInt('ch11_visit_count', _visitCount);
  }

  Future<void> _saveTheme(Ch11AppTheme theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('ch11_theme', theme.index);
    setState(() {
      _currentTheme = theme;
    });
  }

  Future<void> _saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('ch11_user_name', name);
    setState(() {
      _userName = name;
    });
  }

  Future<void> _toggleNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final newValue = !_notificationsEnabled;
    await prefs.setBool('ch11_notifications_enabled', newValue);
    setState(() {
      _notificationsEnabled = newValue;
    });
  }

  Future<void> _addFavoriteBook(String bookTitle) async {
    final prefs = await SharedPreferences.getInstance();
    final updatedFavorites = List<String>.from(_favoriteBooks);
    updatedFavorites.add(bookTitle);
    await prefs.setStringList('ch11_favorite_books', updatedFavorites);
    setState(() {
      _favoriteBooks = updatedFavorites;
    });
  }

  Future<void> _removeFavoriteBook(String bookTitle) async {
    final prefs = await SharedPreferences.getInstance();
    final updatedFavorites = List<String>.from(_favoriteBooks);
    updatedFavorites.remove(bookTitle);
    await prefs.setStringList('ch11_favorite_books', updatedFavorites);
    setState(() {
      _favoriteBooks = updatedFavorites;
    });
  }

  Future<void> _clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('ch11_theme');
    await prefs.remove('ch11_user_name');
    await prefs.remove('ch11_visit_count');
    await prefs.remove('ch11_notifications_enabled');
    await prefs.remove('ch11_favorite_books');
    await _loadUserData();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: getCh11Theme(_currentTheme),
      child: Builder(
        builder: (context) => DataPersistenceScreen(
          currentTheme: _currentTheme,
          userName: _userName,
          visitCount: _visitCount,
          notificationsEnabled: _notificationsEnabled,
          favoriteBooks: _favoriteBooks,
          onThemeChanged: _saveTheme,
          onUserNameChanged: _saveUserName,
          onNotificationsToggled: _toggleNotifications,
          onBookAdded: _addFavoriteBook,
          onBookRemoved: _removeFavoriteBook,
          onClearData: _clearAllData,
        ),
      ),
    );
  }
}
