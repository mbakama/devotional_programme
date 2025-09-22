import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCalendar)),
      body: const Center(child: Text('Calendar view will appear here')),
    );
  }
}
