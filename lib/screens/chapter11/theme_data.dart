import 'package:flutter/material.dart';

enum Ch11AppTheme { light, dark, blue, green, purple }

ThemeData getCh11Theme(Ch11AppTheme theme) {
  switch (theme) {
    case Ch11AppTheme.light:
      return ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
      );
    case Ch11AppTheme.dark:
      return ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
      );
    case Ch11AppTheme.blue:
      return ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      );
    case Ch11AppTheme.green:
      return ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primarySwatch: Colors.green,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.light,
        ),
      );
    case Ch11AppTheme.purple:
      return ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primarySwatch: Colors.purple,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.light,
        ),
      );
  }
}

String getCh11ThemeName(Ch11AppTheme theme) {
  switch (theme) {
    case Ch11AppTheme.light:
      return 'Light';
    case Ch11AppTheme.dark:
      return 'Dark';
    case Ch11AppTheme.blue:
      return 'Blue';
    case Ch11AppTheme.green:
      return 'Green';
    case Ch11AppTheme.purple:
      return 'Purple';
  }
}
