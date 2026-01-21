import 'package:flutter/material.dart';
import 'theme_data.dart';
import 'widgets.dart';

class Chapter10Screen extends StatefulWidget {
  const Chapter10Screen({super.key});

  @override
  State<Chapter10Screen> createState() => _Chapter10ScreenState();
}

class _Chapter10ScreenState extends State<Chapter10Screen> {
  Ch10AppTheme _currentTheme = Ch10AppTheme.light;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: getTheme(_currentTheme),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('Chapter 10: Flutter Themes'),
            actions: [
              IconButton(
                icon: const Icon(Icons.palette),
                onPressed: () => _showThemeSelector(context),
                tooltip: 'Select Theme',
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCurrentThemeCard(context),
                const SizedBox(height: 20),
                _buildThemeControlsSection(context),
                const SizedBox(height: 20),
                _buildWidgetShowcaseSection(context),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showThemeInfo(context),
            child: const Icon(Icons.info),
            tooltip: 'Theme Information',
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentThemeCard(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.palette, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Current Theme',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: Theme.of(context).colorScheme.onPrimaryContainer),
                  const SizedBox(width: 8),
                  Text(
                    getThemeName(_currentTheme),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeControlsSection(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.tune, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Theme Controls',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: Ch10AppTheme.values.map((theme) {
                final isSelected = theme == _currentTheme;
                return FilterChip(
                  label: Text(getThemeName(theme)),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _currentTheme = theme;
                      });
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

  Widget _buildWidgetShowcaseSection(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.widgets, size: 28),
                const SizedBox(width: 12),
                Text(
                  'Widget Showcase',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildButtonRow(context),
            const SizedBox(height: 16),
            _buildCardRow(context),
            const SizedBox(height: 16),
            _buildInputRow(context),
            const SizedBox(height: 16),
            _buildChipRow(context),
          ],
        ),
      ),
    );
  }

  Widget _buildButtonRow(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Buttons', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        const Row(
          children: [
            Expanded(child: ElevatedButton(onPressed: null, child: Text('Elevated'))),
            SizedBox(width: 8),
            Expanded(child: TextButton(onPressed: null, child: Text('Text'))),
            SizedBox(width: 8),
            Expanded(child: OutlinedButton(onPressed: null, child: Text('Outlined'))),
          ],
        ),
      ],
    );
  }

  Widget _buildCardRow(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cards', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            const Expanded(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Standard Card'),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Card(
                color: Color(0xFF000000), // Will be overridden by theme
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Themed Card',
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInputRow(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Input Fields', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        const TextField(
          decoration: InputDecoration(
            labelText: 'Text Field',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.search),
          ),
        ),
      ],
    );
  }

  Widget _buildChipRow(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Chips', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        const Wrap(
          spacing: 8,
          children: [
            Chip(label: Text('Action')),
            ActionChip(label: Text('Input')),
            ChoiceChip(label: Text('Choice'), selected: false, onSelected: null),
            FilterChip(label: Text('Filter'), selected: true, onSelected: null),
          ],
        ),
      ],
    );
  }

  void _showThemeSelector(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Theme'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: Ch10AppTheme.values.length,
            itemBuilder: (context, index) {
              final theme = Ch10AppTheme.values[index];
              final isSelected = theme == _currentTheme;
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(getThemeName(theme)),
                subtitle: Text(getThemeDescription(theme)),
                onTap: () {
                  setState(() {
                    _currentTheme = theme;
                  });
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showThemeInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Theme Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current Theme: ${getThemeName(_currentTheme)}'),
            const SizedBox(height: 8),
            Text('Description: ${getThemeDescription(_currentTheme)}'),
            const SizedBox(height: 16),
            const Text('This demo showcases Flutter\'s theming capabilities including:'),
            const SizedBox(height: 8),
            const Text('• Material Design 3 themes'),
            const Text('• Dark and light variants'),
            const Text('• Custom color schemes'),
            const Text('• Component theming'),
            const Text('• Dynamic theme switching'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
