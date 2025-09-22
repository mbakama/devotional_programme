import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temple_programme/app/app.dart';
import 'package:temple_programme/l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  String _language = 'fr';
  final languages = {'fr': 'Français', 'en': 'English', 'ln': 'Lingála'};
  ThemeMode _currentMode = ThemeMode.system;
  String? _appVersion;

  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      setState(() {
        _appVersion = '${info.version}+${info.buildNumber}';
      });
    } catch (_) {
      // ignore errors
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = ThemeModeController.of(context);
    if (controller != null && controller.mode != _currentMode) {
      setState(() {
        _currentMode = controller.mode;
      });
    }
    final localeController = LocaleController.of(context);
    final currentCode = localeController?.locale?.languageCode;
    setState(() {
      if (localeController?.locale == null) {
        _language = 'system';
      } else if (currentCode != null && currentCode.isNotEmpty) {
        _language = currentCode;
      }
    });
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
      _language = prefs.getString('language') ?? 'system';
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notificationsEnabled', notificationsEnabled);
    if (_language == 'system') {
      await prefs.remove('language');
    } else {
      await prefs.setString('language', _language);
    }
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context).languageDialogTitle),
          content: RadioGroup<String>(
            // value: _language,
            onChanged: (value) {
              setState(() {
                _language = value!;
                _saveSettings();
              });

              if (value == 'system') {
                LocaleController.of(context)?.setLocale(null);
              } else {
                LocaleController.of(context)?.setLocale(Locale(value!));
              }

              Navigator.pop(context);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<String>(
                  value: 'system',
                  title: Text(AppLocalizations.of(context).themeSystem),
                  contentPadding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                ),
                ...languages.entries.map((entry) {
                  return RadioListTile<String>(
                    value: entry.key,
                    title: Text(
                      entry.value,
                      semanticsLabel: 'Select ${entry.value}',
                    ),
                    contentPadding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                  );
                }),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.of(context).cancel),
            ),
          ],
        );

        // return AlertDialog(
        //   title: Text(AppLocalizations.of(context).languageDialogTitle),
        //   content: Column(
        //     mainAxisSize: MainAxisSize.min,
        //     children: [
        //       RadioListTile<String>(
        //         value: 'system',
        //         groupValue: _language,
        //         title: Text(AppLocalizations.of(context).themeSystem),
        //         contentPadding: EdgeInsets.zero,
        //         visualDensity: VisualDensity.compact,
        //         onChanged: (value) {
        //           setState(() {
        //             _language = 'system';
        //             _saveSettings();
        //           });
        //           // Set locale to follow system
        //           LocaleController.of(context)?.setLocale(null);
        //           Navigator.pop(context);
        //         },
        //       ),
        //       ...languages.entries.map((entry) {
        //         return RadioListTile<String>(
        //           value: entry.key,
        //           // ignore: deprecated_member_use
        //           groupValue: _language,
        //           title: Text(
        //             entry.value,
        //             semanticsLabel: 'Select ${entry.value}',
        //           ),
        //           contentPadding: EdgeInsets.zero,
        //           visualDensity: VisualDensity.compact,
        //           // ignore: deprecated_member_use
        //           onChanged: (value) {
        //             setState(() {
        //               _language = value!;
        //               _saveSettings();
        //             });
        //             // Update app locale immediately
        //             LocaleController.of(context)
        //                 ?.setLocale(Locale(value!));
        //             Navigator.pop(context);
        //           },
        //         );
        //       }),
        //     ],
        //   ),
        //   actions: [
        //     TextButton(
        //       onPressed: () => Navigator.pop(context),
        //       child: Text(AppLocalizations.of(context).cancel),
        //     ),
        //   ],
        // );
      },
    );
  }

  // @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text(AppLocalizations.of(context).settingsTitle),
            centerTitle: false,
            pinned: true, // 🔥 garde l’appBar visible en scroll
            floating: false,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go('/'),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  AppLocalizations.of(context).settingsGeneral,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 12),
                // Thème: System / Light / Dark
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.color_lens_outlined),
                          title: Text(
                            AppLocalizations.of(context).themeSectionTitle,
                          ),
                        ),
                        RadioListTile<ThemeMode>(
                          title: Text(AppLocalizations.of(context).themeSystem),
                          value: ThemeMode.system,
                          groupValue: _currentMode,
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() {
                              _currentMode = value;
                            });
                            ThemeModeController.of(
                              context,
                            )?.setMode(ThemeMode.system);
                          },
                        ),
                        RadioListTile<ThemeMode>(
                          title: Text(AppLocalizations.of(context).themeLight),
                          value: ThemeMode.light,
                          groupValue: _currentMode,
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() {
                              _currentMode = value;
                            });
                            ThemeModeController.of(
                              context,
                            )?.setMode(ThemeMode.light);
                          },
                        ),
                        RadioListTile<ThemeMode>(
                          title: Text(AppLocalizations.of(context).themeDark),
                          value: ThemeMode.dark,
                          groupValue: _currentMode,
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() {
                              _currentMode = value;
                            });
                            ThemeModeController.of(
                              context,
                            )?.setMode(ThemeMode.dark);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SwitchListTile(
                    title: Text(
                      AppLocalizations.of(context).notificationsTitle,
                    ),
                    subtitle: Text(
                      AppLocalizations.of(context).notificationsSubtitle,
                    ),
                    value: notificationsEnabled,
                    onChanged: (bool value) {
                      setState(() {
                        notificationsEnabled = value;
                        _saveSettings();
                      });
                    },
                    secondary: const Icon(Icons.notifications),
                  ),
                ),
                Text(
                  AppLocalizations.of(context).reminderSectionTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                // Removed duplicate 'Mode sombre' switches; theme is controlled by the radio group above.
                const SizedBox(height: 12),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.language),
                    title: Text(AppLocalizations.of(context).languageTitle),
                    subtitle: Text(
                      _language == 'system'
                          ? AppLocalizations.of(context).themeSystem
                          : (languages[_language] ?? _language),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: _showLanguageDialog,
                  ),
                ),
                const SizedBox(height: 12),
                // Version
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: Text(AppLocalizations.of(context).settingsVersion),
                    subtitle: Text(_appVersion ?? '—'),
                  ),
                ),
                const SizedBox(height: 12),
                // Share app
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.share_outlined),
                    title: Text(AppLocalizations.of(context).settingsShareApp),
                    onTap: () {
                      final text = AppLocalizations.of(
                        context,
                      ).settingsShareMessage;
                      // Optionally include a link to the store/app website
                      Share.share(text);
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.notifications),
                    title: Text(
                      AppLocalizations.of(context).notificationsTitle,
                    ),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () => context.go('/notifications'),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.info),
                    title: Text(AppLocalizations.of(context).aboutTitle),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () => context.go('/about'),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
