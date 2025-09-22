import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temple_programme/widgets/programm_days_card.dart';
import 'package:temple_programme/widgets/verse_of_day_card.dart';
import '../../l10n/app_localizations.dart';
import '../../models/programme_model.dart';
import '../../services/programme_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2), // creamy background
      appBar: AppBar(
        toolbarHeight: 80,
        title: Padding(
          padding: const EdgeInsets.only(top: 4.0, bottom: 8.0),
          child: Text(
            l10n.appTitle,
            textAlign: TextAlign.left,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Row(
              mainAxisSize: MainAxisSize.min, // 🔑 évite trop d’espace
              children: [
                IconButton(
                  icon: const Icon(Icons.search),
                  iconSize: 24.0,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    showSearch(
                      context: context,
                      delegate: CustomSearchDelegate(),
                    );
                  },
                ),
                const SizedBox(width: 5),
                IconButton(
                  icon: const Icon(Icons.settings),
                  iconSize: 24.0,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => context.go('/settings'),
                ),
              ],
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 16, bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Verset du jour
            _VerseOfDayCard(),
            const SizedBox(height: 28),
            // Titre dynamique selon le contexte du programme
            _ProgrammeSectionTitle(),
            const SizedBox(height: 12),
            _ProgrammeOfDayCard(),
              const SizedBox(height: 28),
            // Menu rapide
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Menu rapide',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 12),
            GridView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                mainAxisExtent: 96,
              ),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              children: [
                _QuickAction(
                  icon: Icons.calendar_today,
                  label: AppLocalizations.of(context).navCalendar,
                  onTap: () => context.go('/calendar'),
                  color: Colors.redAccent.withValues(alpha: 0.08),
                  iconColor: Colors.redAccent,
                ),
                const SizedBox(height: 12),
                _QuickAction(
                  icon: Icons.menu_book_outlined,
                  label: AppLocalizations.of(context).navTexts,
                  onTap: () => context.go('/texts'),
                  color: Colors.teal.withValues(alpha: 0.08),
                  iconColor: Colors.teal,
                ),
                _QuickAction(
                  icon: Icons.school_outlined,
                  label: 'Études',
                  onTap: () => context.go('/programmes'),
                  color: Colors.deepPurple.withValues(alpha: 0.08),
                  iconColor: Colors.deepPurple,
                ),
                _QuickAction(
                  icon: Icons.info_outline,
                  label: AppLocalizations.of(context).navAbout,
                  onTap: () => context.go('/about'),
                  color: Colors.blueGrey.withValues(alpha: 0.08),
                  iconColor: Colors.blueGrey,
                ),
              ],
            ),

            const SizedBox(height: 28),
           
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color iconColor;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VerseOfDayCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const VerseOfDayCard();
  }
}

class _ProgrammeSectionTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ProgrammeOfDay>(
      future: ProgrammeService.fetchProgrammeOfDay(),
      builder: (context, snapshot) {
        String title = 'Prochain événement'; // Titre par défaut
        
        if (snapshot.hasData) {
          final programmeOfDay = snapshot.data!;
          if (programmeOfDay.today) {
            // Si c'est aujourd'hui, adapter le titre selon le nombre de programmes
            if (programmeOfDay.programmes.length > 1) {
              title = 'Événements d\'aujourd\'hui';
            } else {
              title = 'Événement d\'aujourd\'hui';
            }
          } else {
            // Si c'est dans le futur
            title = 'Prochain événement';
          }
        } else if (snapshot.hasError) {
          // En cas d'erreur, garder un titre générique
          title = 'Événements';
        }
        
        return Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        );
      },
    );
  }
}

class _ProgrammeOfDayCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const ProgrammeOfDayCard();
  }
}

class CustomSearchDelegate extends SearchDelegate {
  final List<String> searchItems = [
    'Bahá’í',
    'Prière',
    'Écrits saints',
    'Méditation',
  ];

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = ''; // Efface le champ
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null); // Ferme la recherche
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = searchItems
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(results[index]),
          onTap: () {
            close(context, results[index]); // retourne le choix
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = searchItems
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(suggestions[index]),
          onTap: () {
            query = suggestions[index];
            showResults(context); // affiche résultats
          },
        );
      },
    );
  }
}

class _NextEventCard extends StatelessWidget {
  final String title;
  final String dateTime;
  final String location;

  const _NextEventCard({
    required this.title,
    required this.dateTime,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Texte principal
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(dateTime, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 2),
                  Text(location, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),

            // Icône à droite
            Icon(Icons.account_balance, color: Colors.grey[400], size: 32),
          ],
        ),
      ),
    );
  }
}
