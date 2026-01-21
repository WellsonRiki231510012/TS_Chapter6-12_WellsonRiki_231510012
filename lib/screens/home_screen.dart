import 'package:flutter/material.dart';
import 'chapter6/chapter6_screen.dart';
import 'chapter7/chapter7_screen.dart';
import 'chapter8/chapter8_screen.dart';
import 'chapter9/chapter9_screen.dart';
import 'chapter10/chapter10_screen.dart';
import 'chapter11/chapter11_screen.dart';
import 'chapter12/chapter12_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Chapter Demos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.menu_book, size: 48, color: Colors.white),
                  const SizedBox(height: 16),
                  const Text(
                    'Flutter Demos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Mobile Programming Course',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.widgets,
              title: 'Chapter 6: Flutter Widgets',
              subtitle: 'AlertDialog, TextField, Image, FutureBuilder',
              screen: const Chapter6Screen(),
              color: Colors.blue,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.view_quilt,
              title: 'Chapter 7: Flutter Layouts',
              subtitle: 'Container, Padding, Row, Column, ListView',
              screen: const Chapter7Screen(),
              color: Colors.green,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.devices,
              title: 'Chapter 8: Responsive Interfaces',
              subtitle: 'LayoutBuilder, MediaQuery, adaptive design',
              screen: const Chapter8Screen(),
              color: Colors.indigo,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.menu_book,
              title: 'Chapter 9: BooksApp UI',
              subtitle: 'Complete book library with search',
              screen: const Chapter9Screen(),
              color: Colors.purple,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.palette,
              title: 'Chapter 10: Themes & Styling',
              subtitle: 'Dynamic theme switching with Material 3',
              screen: const Chapter10Screen(),
              color: Colors.orange,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.storage,
              title: 'Chapter 11: Data Persistence',
              subtitle: 'SharedPreferences for settings',
              screen: const Chapter11Screen(),
              color: Colors.teal,
            ),
            _buildDrawerItem(
              context,
              icon: Icons.cloud,
              title: 'Chapter 12: REST API Integration',
              subtitle: 'HTTP methods & Google Books API',
              screen: const Chapter12Screen(),
              color: Colors.red,
            ),
            Divider(),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('About'),
                    content: const Text(
                      'Flutter Chapter Demos\n\n'
                      'A combined application showcasing Flutter concepts '
                      'from chapters 6-12.\n\n'
                      'Version: 1.0.0',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: 7,
        itemBuilder: (context, index) {
          return _buildChapterCard(context, index);
        },
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget screen,
    required Color color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen),
        );
      },
    );
  }

  Widget _buildChapterCard(BuildContext context, int index) {
    final chapters = [
      {
        'title': 'Chapter 6',
        'subtitle': 'Flutter Widgets',
        'icon': Icons.widgets,
        'color': Colors.blue,
      },
      {
        'title': 'Chapter 7',
        'subtitle': 'Flutter Layouts',
        'icon': Icons.view_quilt,
        'color': Colors.green,
      },
      {
        'title': 'Chapter 8',
        'subtitle': 'Responsive UI',
        'icon': Icons.devices,
        'color': Colors.indigo,
      },
      {
        'title': 'Chapter 9',
        'subtitle': 'BooksApp',
        'icon': Icons.menu_book,
        'color': Colors.purple,
      },
      {
        'title': 'Chapter 10',
        'subtitle': 'Themes',
        'icon': Icons.palette,
        'color': Colors.orange,
      },
      {
        'title': 'Chapter 11',
        'subtitle': 'Persistence',
        'icon': Icons.storage,
        'color': Colors.teal,
      },
      {
        'title': 'Chapter 12',
        'subtitle': 'REST API',
        'icon': Icons.cloud,
        'color': Colors.red,
      },
    ];

    final chapter = chapters[index];
    final screens = [
      const Chapter6Screen(),
      const Chapter7Screen(),
      const Chapter8Screen(),
      const Chapter9Screen(),
      const Chapter10Screen(),
      const Chapter11Screen(),
      const Chapter12Screen(),
    ];

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screens[index]),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                (chapter['color'] as Color).withOpacity(0.8),
                chapter['color'] as Color,
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                chapter['icon'] as IconData,
                size: 48,
                color: Colors.white,
              ),
              const SizedBox(height: 12),
              Text(
                chapter['title'] as String,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                chapter['subtitle'] as String,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
