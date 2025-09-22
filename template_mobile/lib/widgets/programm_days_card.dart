import 'package:flutter/material.dart';
import '../models/programme_model.dart';
import '../services/programme_service.dart';

class ProgrammeOfDayCard extends StatefulWidget {
  const ProgrammeOfDayCard({super.key});

  @override
  State<ProgrammeOfDayCard> createState() => _ProgrammeOfDayCardState();
}

class _ProgrammeOfDayCardState extends State<ProgrammeOfDayCard> {
  late Future<ProgrammeOfDay> _programmeFuture;

  @override
  void initState() {
    super.initState();
    // Vider le cache pour déboguer
    _programmeFuture = _fetchProgrammeWithClearCache();
  }

  Future<ProgrammeOfDay> _fetchProgrammeWithClearCache() async {
    await ProgrammeService.clearCache();
    return ProgrammeService.fetchProgrammeOfDay();
  }

  void _refreshVerse() {
    setState(() {
      _programmeFuture = ProgrammeService.fetchProgrammeOfDayForced();
    });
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
        child: FutureBuilder<ProgrammeOfDay>(
          future: _programmeFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              // Vérifier si c'est une erreur "pas de programme trouvé"
              final errorMessage = snapshot.error.toString();
              print('Erreur reçue dans widget programme: $errorMessage');
              final isNoVerseFound = errorMessage.contains('NO_PROGRAMME_FOUND:');

              String displayMessage;
              IconData displayIcon;
              Color displayColor;

              if (isNoVerseFound) {
                // Extraire le message de l'API
                displayMessage = errorMessage.split('NO_PROGRAMME_FOUND:')[1];
                displayIcon = Icons.calendar_today;
                displayColor = theme.colorScheme.primary;
              } else {
                displayMessage = 'Impossible de charger de programme';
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
              final programmeOfDay = snapshot.data!;
              
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    // Indicateur si c'est aujourd'hui
                    if (programmeOfDay.today)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.today, color: Colors.green, size: 16),
                            const SizedBox(width: 8),
                            Text(
                              'Aujourd\'hui',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                    // Liste des programmes
                    ...programmeOfDay.programmes.map((programme) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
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
                                // Titre du programme
                                Text(
                                  programme.title,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 6),
                                
                                // Horaire
                                Row(
                                  children: [
                                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                                    const SizedBox(width: 4),
                                    Text(
                                      programme.dateTime,
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                
                                // Lieu et description sur la même ligne
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Lieu
                                    Expanded(
                                      flex: 1,
                                      child: Row(
                                        children: [
                                          Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              programme.location,
                                              style: Theme.of(context).textTheme.bodySmall,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // Séparateur
                                    if (programme.description != null) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 1,
                                        height: 16,
                                        color: Colors.grey[300],
                                      ),
                                      const SizedBox(width: 8),
                                      
                                      // Description
                                      Expanded(
                                        flex: 1,
                                        child: Text(
                                          programme.description!,
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: Colors.grey[600],
                                            fontStyle: FontStyle.italic,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Icône à droite
                          Icon(
                            programmeOfDay.today ? Icons.event_available : Icons.event,
                            color: programmeOfDay.today ? Colors.green : Colors.grey[400],
                            size: 32,
                          ),
                        ],
                      ),
                    )).toList(),
                  ],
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
