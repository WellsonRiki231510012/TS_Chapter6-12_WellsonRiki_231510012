import 'package:flutter/material.dart';

class Ch8LayoutSection extends StatelessWidget {
  final String title;
  final Color color;
  final List<Ch8LayoutCard> layouts;

  const Ch8LayoutSection({
    super.key,
    required this.title,
    required this.color,
    required this.layouts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: layouts,
          ),
        ),
      ],
    );
  }
}

class Ch8LayoutCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final void Function(BuildContext) onTap;

  const Ch8LayoutCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Colors.indigo),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => onTap(context),
      ),
    );
  }
}
