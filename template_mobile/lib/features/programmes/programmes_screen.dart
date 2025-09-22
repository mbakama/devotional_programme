import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class ProgrammesScreen extends StatelessWidget {
  const ProgrammesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navProgrammes)),
      body: const Center(child: Text('Programmes list will appear here')),
    );
  }
}
