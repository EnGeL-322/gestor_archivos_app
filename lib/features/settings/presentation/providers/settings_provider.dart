import 'package:flutter/material.dart';

enum ExplorerViewMode { list, grid }
enum ExplorerSortMode { name, size, date, type }

class SettingsProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.system;
  bool showHiddenFiles = false;
  ExplorerViewMode defaultViewMode = ExplorerViewMode.list;
  ExplorerSortMode defaultSortMode = ExplorerSortMode.name;

  void toggleTheme(bool dark) {
    themeMode = dark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleHiddenFiles(bool value) {
    showHiddenFiles = value;
    notifyListeners();
  }

  void setViewMode(ExplorerViewMode mode) {
    defaultViewMode = mode;
    notifyListeners();
  }

  void setSortMode(ExplorerSortMode mode) {
    defaultSortMode = mode;
    notifyListeners();
  }
}
