import 'package:flutter/material.dart';
import 'widgets.dart';

class Chapter7Screen extends StatelessWidget {
  const Chapter7Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 7: Flutter Layouts'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Ch7LayoutSection(
            title: 'Single-Child Layout Widgets',
            color: Colors.deepPurple,
            layouts: [
              Ch7LayoutCard(
                title: 'Container',
                description: 'Styled container with padding and margin',
                icon: Icons.crop_square,
                onTap: (ctx) => _showContainerDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'Padding',
                description: 'Adds empty space around child widgets',
                icon: Icons.padding,
                onTap: (ctx) => _showPaddingDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'SizedBox',
                description: 'Box with fixed size constraints',
                icon: Icons.square,
                onTap: (ctx) => _showSizedBoxDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'ConstrainedBox',
                description: 'Applies additional constraints to child',
                icon: Icons.aspect_ratio,
                onTap: (ctx) => _showConstrainedBoxDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'IntrinsicWidth',
                description: 'Sizes child to intrinsic width',
                icon: Icons.width_normal,
                onTap: (ctx) => _showIntrinsicWidthDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'IntrinsicHeight',
                description: 'Sizes child to intrinsic height',
                icon: Icons.height,
                onTap: (ctx) => _showIntrinsicHeightDemo(ctx),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Ch7LayoutSection(
            title: 'Multi-Child Layout Widgets',
            color: Colors.lightGreen,
            layouts: [
              Ch7LayoutCard(
                title: 'Row',
                description: 'Arranges children horizontally',
                icon: Icons.view_column,
                onTap: (ctx) => _showRowDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'Column',
                description: 'Arranges children vertically',
                icon: Icons.view_stream,
                onTap: (ctx) => _showColumnDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'Stack',
                description: 'Overlaps children on top of each other',
                icon: Icons.layers,
                onTap: (ctx) => _showStackDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'IndexedStack',
                description: 'Stack showing one child at a time',
                icon: Icons.filter_none,
                onTap: (ctx) => _showIndexedStackDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'ListView',
                description: 'Scrollable list of widgets',
                icon: Icons.list,
                onTap: (ctx) => _showListViewDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'GridView',
                description: 'Scrollable 2D array of widgets',
                icon: Icons.grid_on,
                onTap: (ctx) => _showGridViewDemo(ctx),
              ),
              Ch7LayoutCard(
                title: 'Table',
                description: 'Table of widgets with rows and columns',
                icon: Icons.grid_3x3,
                onTap: (ctx) => _showTableDemo(ctx),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showContainerDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Container Demo'),
        content: Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            border: Border.all(color: Colors.blue, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text('Styled Container'),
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

  void _showPaddingDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Padding Demo'),
        content: Container(
          color: Colors.grey[200],
          padding: const EdgeInsets.all(20),
          child: Container(
            color: Colors.orange[200],
            child: const Text('Padded Content', textAlign: TextAlign.center),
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

  void _showSizedBoxDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('SizedBox Demo'),
        content: Center(
          child: SizedBox(
            width: 100,
            height: 100,
            child: Container(
              color: Colors.purple,
              child: const Center(
                child: Text('100x100', style: TextStyle(color: Colors.white)),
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

  void _showConstrainedBoxDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ConstrainedBox Demo'),
        content: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: 100,
            minHeight: 50,
            maxWidth: 200,
            maxHeight: 100,
          ),
          child: Container(
            color: Colors.teal,
            child: const Center(
              child: Text('Constrained\nBox', textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white)),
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

  void _showIntrinsicWidthDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('IntrinsicWidth Demo'),
        content: IntrinsicWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: Colors.red[200],
                padding: const EdgeInsets.all(8),
                child: const Text('Short'),
              ),
              Container(
                color: Colors.blue[200],
                padding: const EdgeInsets.all(8),
                child: const Text('Much longer text'),
              ),
              Container(
                color: Colors.green[200],
                padding: const EdgeInsets.all(8),
                child: const Text('Mid'),
              ),
            ],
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

  void _showIntrinsicHeightDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('IntrinsicHeight Demo'),
        content: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                color: Colors.red[200],
                padding: const EdgeInsets.all(8),
                child: const Text('Short'),
              ),
              Container(
                color: Colors.blue[200],
                padding: const EdgeInsets.all(8),
                child: const Text('Tall\nMulti-line\ntext'),
              ),
              Container(
                color: Colors.green[200],
                padding: const EdgeInsets.all(8),
                child: const Text('Mid'),
              ),
            ],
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

  void _showRowDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Row Demo'),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(color: Colors.red, width: 50, height: 50),
            Container(color: Colors.green, width: 50, height: 50),
            Container(color: Colors.blue, width: 50, height: 50),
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

  void _showColumnDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Column Demo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(color: Colors.red, width: 50, height: 50),
            Container(color: Colors.green, width: 50, height: 50),
            Container(color: Colors.blue, width: 50, height: 50),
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

  void _showStackDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Stack Demo'),
        content: SizedBox(
          width: 200,
          height: 200,
          child: Stack(
            children: [
              Container(color: Colors.red, width: 150, height: 150),
              Positioned(
                top: 25,
                left: 25,
                child: Container(color: Colors.green, width: 100, height: 100),
              ),
              Positioned(
                top: 50,
                left: 50,
                child: Container(color: Colors.blue, width: 50, height: 50),
              ),
            ],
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

  void _showIndexedStackDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('IndexedStack Demo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: IndexedStack(
                  index: 1,
                  children: [
                    Container(color: Colors.red, child: const Center(child: Text('1'))),
                    Container(color: Colors.green, child: const Center(child: Text('2'))),
                    Container(color: Colors.blue, child: const Center(child: Text('3'))),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(3, (index) {
                  return ElevatedButton(
                    onPressed: () {
                      setState(() {});
                    },
                    child: Text('$index'),
                  );
                }),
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

  void _showListViewDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ListView Demo'),
        content: SizedBox(
          width: double.maxFinite,
          height: 200,
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) => ListTile(
              title: Text('Item ${index + 1}'),
              leading: CircleAvatar(child: Text('${index + 1}')),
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

  void _showGridViewDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('GridView Demo'),
        content: SizedBox(
          width: double.maxFinite,
          height: 200,
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: 9,
            itemBuilder: (context, index) => Container(
              color: Colors.primaries[index % Colors.primaries.length],
              child: Center(
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 20),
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

  void _showTableDemo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Table Demo'),
        content: Table(
          border: TableBorder.all(),
          children: const [
            TableRow(children: [
              TableCell(child: Center(child: Text('Header 1'))),
              TableCell(child: Center(child: Text('Header 2'))),
              TableCell(child: Center(child: Text('Header 3'))),
            ]),
            TableRow(children: [
              TableCell(child: Center(child: Text('Row 1, Col 1'))),
              TableCell(child: Center(child: Text('Row 1, Col 2'))),
              TableCell(child: Center(child: Text('Row 1, Col 3'))),
            ]),
            TableRow(children: [
              TableCell(child: Center(child: Text('Row 2, Col 1'))),
              TableCell(child: Center(child: Text('Row 2, Col 2'))),
              TableCell(child: Center(child: Text('Row 2, Col 3'))),
            ]),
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
}
