import 'package:flutter/material.dart';
import 'widgets.dart';

class Chapter6Screen extends StatelessWidget {
  const Chapter6Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 6: Flutter Widgets'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Ch6WidgetCard(
            title: 'AlertDialog',
            description: 'Material and Cupertino alert dialogs',
            icon: Icons.warning,
            onTap: (ctx) => _showAlertDialog(ctx),
          ),
          Ch6WidgetCard(
            title: 'TextField',
            description: 'Text input widget',
            icon: Icons.text_fields,
            onTap: (ctx) => _showTextField(ctx),
          ),
          Ch6WidgetCard(
            title: 'Image',
            description: 'Image display widget',
            icon: Icons.image,
            onTap: (ctx) => _showImage(ctx),
          ),
          Ch6WidgetCard(
            title: 'FutureBuilder',
            description: 'Asynchronous data handling',
            icon: Icons.hourglass_empty,
            onTap: (ctx) => _showFutureBuilder(ctx),
          ),
          Ch6WidgetCard(
            title: 'StreamBuilder',
            description: 'Real-time data streams',
            icon: Icons.stream,
            onTap: (ctx) => _showStreamBuilder(ctx),
          ),
          Ch6WidgetCard(
            title: 'Placeholder',
            description: 'Loading state widget',
            icon: Icons.hourglass_empty,
            onTap: (ctx) => _showPlaceholder(ctx),
          ),
          Ch6WidgetCard(
            title: 'ToggleButtons',
            description: 'Multiple selection widget',
            icon: Icons.toggle_on,
            onTap: (ctx) => _showToggleButtons(ctx),
          ),
        ],
      ),
    );
  }

  void _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('AlertDialog Demo'),
        content: const Text('This is a Material Design alert dialog.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showTextField(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        String text = '';
        return AlertDialog(
          title: const Text('TextField Demo'),
          content: TextField(
            decoration: const InputDecoration(
              hintText: 'Enter text here...',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => text = value,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  void _showImage(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Image Demo'),
        content: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.image, size: 50, color: Colors.grey[600]),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showFutureBuilder(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('FutureBuilder Demo'),
        content: FutureBuilder<String>(
          future: Future.delayed(const Duration(seconds: 2), () => 'Data loaded!'),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return Text(snapshot.data ?? 'No data');
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showStreamBuilder(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('StreamBuilder Demo'),
        content: StreamBuilder<int>(
          stream: Stream.periodic(const Duration(seconds: 1), (count) => count),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Text('Count: ${snapshot.data}');
            } else {
              return const Text('Waiting for stream...');
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showPlaceholder(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Placeholder Demo'),
        content: SizedBox(
          width: 200,
          height: 200,
          child: Placeholder(
            color: Colors.grey[400]!,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showToggleButtons(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        List<bool> isSelected = [false, false, false];
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text('ToggleButtons Demo'),
            content: ToggleButtons(
              children: const [
                Icon(Icons.format_bold),
                Icon(Icons.format_italic),
                Icon(Icons.format_underlined),
              ],
              isSelected: isSelected,
              onPressed: (index) {
                setState(() {
                  isSelected[index] = !isSelected[index];
                });
              },
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
    );
  }
}
