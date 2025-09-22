import 'package:flutter/material.dart';
import '../models/verse_of_day.dart';
import '../services/verse_service.dart';
import '../features/verse/verse_detail_screen.dart';

class VerseOfDayCard extends StatefulWidget {
  const VerseOfDayCard({super.key});

  @override
  State<VerseOfDayCard> createState() => _VerseOfDayCardState();
}

class _VerseOfDayCardState extends State<VerseOfDayCard> {
  late Future<VerseOfDay> _verseFuture;

  @override
  void initState() {
    super.initState();
    _verseFuture = VerseService.fetchVerseOfDay();
  }

  void _refreshVerse() {
    setState(() {
      _verseFuture = VerseService.fetchVerseOfDayForced();
    });
  }

  // Générer la date formatée localement (ex: "Ven. 20 sep 2025")
  String _getFormattedDate() {
    final now = DateTime.now();

    // Jours de la semaine en français (abrégés)
    const daysOfWeek = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];

    // Mois en français (abrégés)
    const months = [
      'jan',
      'fév',
      'mar',
      'avr',
      'mai',
      'jun',
      'jul',
      'aoû',
      'sep',
      'oct',
      'nov',
      'déc',
    ];

    final dayOfWeek = daysOfWeek[now.weekday - 1]; // weekday commence à 1
    final day = now.day;
    final month = months[now.month - 1]; // month commence à 1
    final year = now.year;

    return '$dayOfWeek. $day $month $year';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surface = theme.colorScheme.surface;

    return RefreshIndicator(
      onRefresh: () async {
        _refreshVerse();
        // Attendre un peu pour que l'animation soit visible
        await Future.delayed(const Duration(milliseconds: 500));
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: FutureBuilder<VerseOfDay>(
          future: _verseFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              // Vérifier si c'est une erreur "pas de verset trouvé"
              final errorMessage = snapshot.error.toString();
              print('Erreur reçue dans widget: $errorMessage');
              final isNoVerseFound = errorMessage.contains('NO_VERSE_FOUND:');

              String displayMessage;
              IconData displayIcon;
              Color displayColor;

              if (isNoVerseFound) {
                // Extraire le message de l'API
                displayMessage = errorMessage.split('NO_VERSE_FOUND:')[1];
                displayIcon = Icons.calendar_today;
                displayColor = theme.colorScheme.primary;
              } else {
                displayMessage = 'Impossible de charger le verset du jour';
                displayIcon = Icons.error_outline;
                displayColor = theme.colorScheme.error;
              }

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(displayIcon, color: displayColor),
                      const SizedBox(height: 8),
                      Text(
                        displayMessage,
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            } else if (snapshot.hasData) {
              final verse = snapshot.data!;
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => VerseDetailScreen(verse: verse),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.amber.withValues(alpha: 0.18), surface],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🟢 Ligne : période + date
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Ecrit saint du ${verse.period}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                              overflow: TextOverflow.ellipsis, // coupe si trop long
                            ),
                          ),
                          const SizedBox(width: 8), // petit espace pour respirer
                          Text(
                            _getFormattedDate(),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // 🟢 Titre
                      Center(
                        child: Text(
                          verse.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            color: theme.colorScheme.primary,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // 🟢 Texte principal avec aperçu (hauteur contrôlée)
                      Container(
                        height: 200, // Hauteur fixe pour l'aperçu
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Zone de texte avec hauteur flexible
                            Flexible(
                              child: Text(
                                verse.verse,
                                style: theme.textTheme.bodyLarge,
                                textAlign: TextAlign.justify,
                                overflow: TextOverflow.visible,
                                maxLines: 8, // Limite les lignes pour éviter le débordement
                              ),
                            ),
                            const SizedBox(height: 4),
                            // "..." si le texte est long
                            Container(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '...',
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // 🟢 Ligne : référence + auteur + indicateur cliquable
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Flexible(
                                  flex: 1,
                                  child: Text(
                                    verse.reference,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                                if (verse.author != null &&
                                    verse.author!.isNotEmpty) ...[
                                  const SizedBox(width: 6),
                                  Flexible(
                                    flex: 1,
                                    child: Text(
                                      '- ${verse.author}',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: theme.hintColor,
                                            fontWeight: FontWeight.w600,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Lire plus',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: 12,
                                  color: theme.colorScheme.primary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
