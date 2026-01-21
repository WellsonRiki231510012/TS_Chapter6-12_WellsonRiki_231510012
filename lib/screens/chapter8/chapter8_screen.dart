import 'package:flutter/material.dart';
import 'widgets.dart';

class Chapter8Screen extends StatelessWidget {
  const Chapter8Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 8: Responsive Interfaces'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Ch8LayoutSection(
            title: 'Flex & Spacing Widgets',
            color: Colors.indigo,
            layouts: [
              Ch8LayoutCard(
                title: 'FittedBox',
                description: 'Fits child in available space, scales down if needed',
                icon: Icons.fit_screen,
                onTap: (ctx) => _showFittedBoxDemo(ctx),
              ),
              Ch8LayoutCard(
                title: 'Expanded',
                description: 'Expands child to fill available space in Row/Column',
                icon: Icons.expand,
                onTap: (ctx) => _showExpandedDemo(ctx),
              ),
              Ch8LayoutCard(
                title: 'Flexible',
                description: 'Flexible sizing in Row/Column with flex factors',
                icon: Icons.aspect_ratio,
                onTap: (ctx) => _showFlexibleDemo(ctx),
              ),
              Ch8LayoutCard(
                title: 'FractionallySizedBox',
                description: 'Sizes child to fraction of available space',
                icon: Icons.crop_square,
                onTap: (ctx) => _showFractionallySizedBoxDemo(ctx),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Ch8LayoutSection(
            title: 'Advanced Layout Widgets',
            color: Colors.teal,
            layouts: [
              Ch8LayoutCard(
                title: 'LayoutBuilder',
                description: 'Builds widgets based on parent constraints',
                icon: Icons.build,
                onTap: (ctx) => _showLayoutBuilderDemo(ctx),
              ),
              Ch8LayoutCard(
                title: 'Wrap',
                description: 'Wraps children when they run out of space',
                icon: Icons.wrap_text,
                onTap: (ctx) => _showWrapDemo(ctx),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showFittedBoxDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('FittedBox Demo'),
        content: SizedBox(
          width: 200,
          height: 100,
          child: FittedBox(
            child: Container(
              width: 300,
              height: 80,
              color: Colors.purple,
              child: Center(
                child: Text(
                  'I will be scaled down to fit!',
                  style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 20),
                ),
              ),
            ),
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

  void _showExpandedDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Expanded Demo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      color: Colors.red,
                      height: 50,
                      child: const Center(child: Text('Flex 2', style: TextStyle(color: Colors.white))),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      color: Colors.green,
                      height: 50,
                      child: const Center(child: Text('Flex 1', style: TextStyle(color: Colors.white))),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.blue,
                      height: 50,
                      child: const Center(child: Text('Equal', style: TextStyle(color: Colors.white))),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.orange,
                      height: 50,
                      child: const Center(child: Text('Equal', style: TextStyle(color: Colors.white))),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  void _showFlexibleDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Flexible Demo'),
        content: Row(
          children: [
            Flexible(
              flex: 1,
              fit: FlexFit.tight,
              child: Container(
                color: Colors.blue,
                height: 100,
                child: const Center(child: Text('Flex 1\nTight', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white))),
              ),
            ),
            Flexible(
              flex: 2,
              fit: FlexFit.loose,
              child: Container(
                color: Colors.green,
                height: 80,
                child: const Center(child: Text('Flex 2\nLoose', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white))),
              ),
            ),
          ],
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

  void _showFractionallySizedBoxDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('FractionallySizedBox Demo'),
        content: Row(
          children: [
            FractionallySizedBox(
              widthFactor: 0.5,
              child: Container(
                color: Colors.red,
                height: 100,
                child: const Center(child: Text('50% Width', style: TextStyle(color: Colors.white))),
              ),
            ),
            FractionallySizedBox(
              widthFactor: 0.3,
              child: Container(
                color: Colors.blue,
                height: 100,
                child: const Center(child: Text('30% Width', style: TextStyle(color: Colors.white))),
              ),
            ),
            FractionallySizedBox(
              widthFactor: 0.2,
              child: Container(
                color: Colors.green,
                height: 100,
                child: const Center(child: Text('20% Width', style: TextStyle(color: Colors.white))),
              ),
            ),
          ],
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

  void _showLayoutBuilderDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('LayoutBuilder Demo'),
        content: SizedBox(
          width: 300,
          height: 200,
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              if (constraints.maxWidth > 200) {
                // Wide layout
                return Row(
                  children: [
                    Container(
                      color: Colors.blue,
                      width: constraints.maxWidth * 0.3,
                      height: 100,
                      child: const Center(child: Text('30%', style: TextStyle(color: Colors.white))),
                    ),
                    Container(
                      color: Colors.green,
                      width: constraints.maxWidth * 0.7,
                      height: 100,
                      child: const Center(child: Text('70%', style: TextStyle(color: Colors.white))),
                    ),
                  ],
                );
              } else {
                // Narrow layout
                return Column(
                  children: [
                    Container(
                      color: Colors.red,
                      width: double.infinity,
                      height: 50,
                      child: const Center(child: Text('Narrow Layout', style: TextStyle(color: Colors.white))),
                    ),
                    Container(
                      color: Colors.orange,
                      width: double.infinity,
                      height: 50,
                      child: const Center(child: Text('Stacked', style: TextStyle(color: Colors.white))),
                    ),
                  ],
                );
              }
            },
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

  void _showWrapDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Wrap Demo'),
        content: Wrap(
          direction: Axis.horizontal,
          spacing: 8,
          runSpacing: 8,
          children: [
            'Item 1',
            'Item 2',
            'Long Item 3',
            'Item 4',
            'Very Long Item 5',
            'Item 6',
            'Item 7',
          ].map((item) => Chip(
            label: Text(item),
            backgroundColor: Colors.primaries[item.length % Colors.primaries.length],
            labelStyle: const TextStyle(color: Colors.white),
          )).toList(),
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
}
