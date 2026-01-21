import 'package:flutter/material.dart';
import 'theme_data.dart';

const List<Map<String, dynamic>> _availableBooks = [
  {'title': 'The Great Gatsby', 'author': 'F. Scott Fitzgerald', 'color': Colors.blue},
  {'title': 'To Kill a Mockingbird', 'author': 'Harper Lee', 'color': Colors.green},
  {'title': '1984', 'author': 'George Orwell', 'color': Colors.red},
  {'title': 'Pride and Prejudice', 'author': 'Jane Austen', 'color': Colors.pink},
  {'title': 'The Catcher in the Rye', 'author': 'J.D. Salinger', 'color': Colors.orange},
  {'title': 'Animal Farm', 'author': 'George Orwell', 'color': Colors.brown},
];

class DataPersistenceScreen extends StatelessWidget {
  final Ch11AppTheme currentTheme;
  final String userName;
  final int visitCount;
  final bool notificationsEnabled;
  final List<String> favoriteBooks;
  final Function(Ch11AppTheme) onThemeChanged;
  final Function(String) onUserNameChanged;
  final Function() onNotificationsToggled;
  final Function(String) onBookAdded;
  final Function(String) onBookRemoved;
  final Function() onClearData;

  const DataPersistenceScreen({
    super.key,
    required this.currentTheme,
    required this.userName,
    required this.visitCount,
    required this.notificationsEnabled,
    required this.favoriteBooks,
    required this.onThemeChanged,
    required this.onUserNameChanged,
    required this.onNotificationsToggled,
    required this.onBookAdded,
    required this.onBookRemoved,
    required this.onClearData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 11: Data Persistence'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () => _showClearDataDialog(context),
            tooltip: 'Clear All Data',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserStatsCard(context),
            const SizedBox(height: 16),
            _buildUserProfileCard(context),
            const SizedBox(height: 16),
            _buildThemeSelectorCard(context),
            const SizedBox(height: 16),
            _buildSettingsCard(context),
            const SizedBox(height: 16),
            _buildFavoriteBooksCard(context),
            const SizedBox(height: 16),
            _buildAvailableBooksCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildUserStatsCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.analytics, size: 28, color: Theme.of(context).primaryColor),
                const SizedBox(width: 12),
                Text(
                  'User Statistics',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(Icons.person, size: 32, color: Theme.of(context).primaryColor),
                    const SizedBox(height: 8),
                    Text(
                      userName,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Text('Name'),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.visibility, size: 32, color: Theme.of(context).primaryColor),
                    const SizedBox(height: 8),
                    Text(
                      '$visitCount',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Text('Visits'),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.bookmark, size: 32, color: Theme.of(context).primaryColor),
                    const SizedBox(height: 8),
                    Text(
                      '${favoriteBooks.length}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Text('Favorites'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfileCard(BuildContext context) {
    final TextEditingController nameController = TextEditingController(text: userName);

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.edit, size: 28, color: Theme.of(context).primaryColor),
                const SizedBox(width: 12),
                Text(
                  'User Profile',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                hintText: 'Enter your name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  onUserNameChanged(value);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Name updated to: $value')),
                  );
                }
              },
            ),
            const SizedBox(height: 8),
            Text(
              'Your name is automatically saved and persists across app sessions.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSelectorCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.palette, size: 28, color: Theme.of(context).primaryColor),
                const SizedBox(width: 12),
                Text(
                  'Theme Persistence',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Select a theme. Your choice will be saved and restored when you reopen the app.',
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: Ch11AppTheme.values.map((theme) {
                final isSelected = theme == currentTheme;
                return FilterChip(
                  label: Text(getCh11ThemeName(theme)),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      onThemeChanged(theme);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Theme changed to ${getCh11ThemeName(theme)}')),
                      );
                    }
                  },
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  selectedColor: Theme.of(context).colorScheme.primary,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.settings, size: 28, color: Theme.of(context).primaryColor),
                const SizedBox(width: 12),
                Text(
                  'Settings',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Push Notifications'),
              subtitle: const Text('Enable/disable push notifications'),
              value: notificationsEnabled,
              onChanged: (value) {
                onNotificationsToggled();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Notifications ${value ? 'enabled' : 'disabled'}')),
                );
              },
              secondary: const Icon(Icons.notifications),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteBooksCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.favorite, size: 28, color: Colors.red),
                const SizedBox(width: 12),
                Text(
                  'Favorite Books (${favoriteBooks.length})',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (favoriteBooks.isEmpty)
              const Center(
                child: Column(
                  children: [
                    Icon(Icons.menu_book, size: 48, color: Colors.grey),
                    SizedBox(height: 8),
                    Text(
                      'No favorite books yet.\nAdd some from the available books below!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: favoriteBooks.length,
                itemBuilder: (context, index) {
                  final bookTitle = favoriteBooks[index];
                  return ListTile(
                    leading: Icon(Icons.book, color: Theme.of(context).primaryColor),
                    title: Text(bookTitle),
                    trailing: IconButton(
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                      onPressed: () {
                        onBookRemoved(bookTitle);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Removed "$bookTitle" from favorites')),
                        );
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableBooksCard(BuildContext context) {
    final availableToAdd = _availableBooks.where((book) => !favoriteBooks.contains(book['title'])).toList();

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.library_books, size: 28, color: Theme.of(context).primaryColor),
                const SizedBox(width: 12),
                Text(
                  'Available Books',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (availableToAdd.isEmpty)
              const Center(
                child: Text(
                  'All books have been added to your favorites!',
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: availableToAdd.length,
                itemBuilder: (context, index) {
                  final book = availableToAdd[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: book['color'] as Color?,
                      child: const Icon(Icons.book, color: Colors.white),
                    ),
                    title: Text(book['title'] as String),
                    subtitle: Text('by ${book['author']}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.add_circle, color: Colors.green),
                      onPressed: () {
                        onBookAdded(book['title'] as String);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Added "${book['title']}" to favorites')),
                        );
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showClearDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text('This will reset all your saved data including name, theme, settings, and favorite books. Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onClearData();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All data cleared successfully')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}
