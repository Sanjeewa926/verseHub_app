import 'package:flutter/material.dart';

class ThemeNotifier extends ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}

class ThemeSwitcher extends InheritedWidget {
  final ThemeNotifier themeNotifier;

  // ignore: use_super_parameters
  const ThemeSwitcher({
    super.key,
    required Widget child,
    required this.themeNotifier,
  }) : super(child: child);

  static ThemeSwitcher of(BuildContext context) {
    final ThemeSwitcher? result =
        context.dependOnInheritedWidgetOfExactType<ThemeSwitcher>();
    assert(result != null, 'No ThemeSwitcher found in context');
    return result!;
  }

  void switchTheme() {
    themeNotifier.toggleTheme();
  }

  @override
  bool updateShouldNotify(ThemeSwitcher oldWidget) =>
      themeNotifier != oldWidget.themeNotifier;
}
