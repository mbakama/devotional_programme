import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class TextsScreen extends StatelessWidget {
  const TextsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navTexts)),
      body: const Center(child: Text('Sacred texts library will appear here')),
    );
  }
}
