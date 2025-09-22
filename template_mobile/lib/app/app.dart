import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import 'router.dart';
import 'theme/theme.dart';

class TempleApp extends StatefulWidget {
  const TempleApp({super.key});

  @override
  State<TempleApp> createState() => _TempleAppState();
}

class _TempleAppState extends State<TempleApp> {
  ThemeMode _themeMode = ThemeMode.system;
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    _loadThemeMode();
    _loadLocale();
  }

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    // Preferred: read string themeMode
    final storedMode = prefs.getString('themeMode');
    if (storedMode != null) {
      setState(() {
        switch (storedMode) {
          case 'dark':
            _themeMode = ThemeMode.dark;
            break;
          case 'light':
            _themeMode = ThemeMode.light;
            break;
          default:
            _themeMode = ThemeMode.system;
        }
      });
      return;
    }
    // Backward compatibility: legacy bool 'darkMode'
    final legacyDark = prefs.getBool('darkMode');
    if (legacyDark != null) {
      setState(() {
        _themeMode = legacyDark ? ThemeMode.dark : ThemeMode.light;
      });
      // Migrate to string key
      await prefs.setString('themeMode', legacyDark ? 'dark' : 'light');
    }
  }

  Future<void> _setThemeMode(ThemeMode mode) async {
    setState(() {
      _themeMode = mode;
    });
    final prefs = await SharedPreferences.getInstance();
    switch (mode) {
      case ThemeMode.system:
        await prefs.setString('themeMode', 'system');
        break;
      case ThemeMode.light:
        await prefs.setString('themeMode', 'light');
        break;
      case ThemeMode.dark:
        await prefs.setString('themeMode', 'dark');
        break;
    }
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('language');
    if (code != null && code.isNotEmpty) {
      setState(() {
        _locale = Locale(code);
      });
    }
  }

  Future<void> _setLocale(Locale? locale) async {
    setState(() {
      _locale = locale;
    });
    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove('language');
    } else {
      await prefs.setString('language', locale.languageCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ThemeModeController(
      mode: _themeMode,
      setMode: _setThemeMode,
      child: LocaleController(
        locale: _locale,
        setLocale: _setLocale,
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Temple',
          onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
          routerConfig: appRouter,
          theme: buildLightTheme(),
          darkTheme: buildDarkTheme(),
          themeMode: _themeMode,
          locale: _locale,
          localeResolutionCallback: (Locale? locale, Iterable<Locale> supported) {
            // If all default delegates support the incoming locale, use it.
            if (locale != null &&
                GlobalMaterialLocalizations.delegate.isSupported(locale) &&
                GlobalCupertinoLocalizations.delegate.isSupported(locale) &&
                GlobalWidgetsLocalizations.delegate.isSupported(locale)) {
              return locale;
            }
            // Fallback mapping for unsupported locales (e.g., 'ln').
            if (locale != null) {
              switch (locale.languageCode) {
                case 'ln':
                  return const Locale('fr');
              }
            }
            // Default to the first supported locale (typically en).
            return supported.isNotEmpty ? supported.first : const Locale('en');
          },
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
  }
}

class ThemeModeController extends InheritedWidget {
  final ThemeMode mode;
  final Future<void> Function(ThemeMode) setMode;

  const ThemeModeController({
    super.key,
    required this.mode,
    required this.setMode,
    required super.child,
  });

  static ThemeModeController? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ThemeModeController>();
  }

  @override
  bool updateShouldNotify(covariant ThemeModeController oldWidget) {
    return oldWidget.mode != mode;
  }
}

class LocaleController extends InheritedWidget {
  final Locale? locale;
  final Future<void> Function(Locale?) setLocale;

  const LocaleController({
    super.key,
    required this.locale,
    required this.setLocale,
    required super.child,
  });

  static LocaleController? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<LocaleController>();
  }

  @override
  bool updateShouldNotify(covariant LocaleController oldWidget) {
    return oldWidget.locale != locale;
  }
}
