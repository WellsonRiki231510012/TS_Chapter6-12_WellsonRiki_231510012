import 'package:flutter/material.dart';

class Ch6WidgetCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final void Function(BuildContext) onTap;

  const Ch6WidgetCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Colors.blue),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => onTap(context),
      ),
    );
  }
}
