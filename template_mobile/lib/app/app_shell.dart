// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class AppShell extends StatelessWidget {
//   final Widget child;
//   final GoRouterState state; // ajouter pour récupérer location
//   const AppShell({super.key, required this.child, required this.state});

//   @override
//   Widget build(BuildContext context) {
//     // Indice de la page active basé sur la route actuelle
//     final String location = state.uri.toString();
//     int currentIndex = 0;

//     if (location.startsWith('/programmes')) {
//       currentIndex = 1;
//     } else if (location.startsWith('/texts')) {
//       currentIndex = 2;
//     } else if (location.startsWith('/calendar')) {
//       currentIndex = 3;
//     }

//     // } else if (location.startsWith('/about')) {
//     //   currentIndex = 4;
//     // }

//     return Scaffold(
//       body: child,
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: currentIndex,
//         onTap: (index) {
//           switch (index) {
//             case 0:
//               context.go('/');
//               break;
//             case 1:
//               context.go('/programmes');
//               break;
//             case 2:
//               context.go('/texts');
//               break;
//             case 3:
//               context.go('/calendar');
//               break;
//             // case 4:
//             //   context.go('/about');
//             //   break;
//           }
//         },
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
//         selectedItemColor: Theme.of(context).colorScheme.primary,
//         unselectedItemColor: Theme.of(
//           context,
//         ).colorScheme.onSurface.withValues(alpha: 0.6),
//         showSelectedLabels: true,
//         showUnselectedLabels: true,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             label: 'Accueil',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.list_alt_outlined),
//             label: 'Programmes',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.book_outlined),
//             label: 'Écrits',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_today_outlined),
//             label: 'Calendrier',
//           ),
//           // BottomNavigationBarItem(
//           //   icon: Icon(Icons.info_outline),
//           //   label: 'À propos',
//           // ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  final GoRouterState state;

  const AppShell({super.key, required this.child, required this.state});

  @override
  Widget build(BuildContext context) {
    final String location = state.uri.toString();

    // Définir si le BottomNavigationBar doit être affiché
    final showBottomNav = !location.startsWith('/');

    // Map des routes vers l’index du BottomNavigationBar
    final routeIndex = {
      '/': -1, // index invalide pour cacher nav
      '/programmes': 0,
      '/texts': 1,
      '/calendar': 2,
      // '/about': 3, // à décommenter si nécessaire
    };

    // Déterminer l’index actif
    int currentIndex = routeIndex.entries
        .firstWhere(
          (e) => location.startsWith(e.key),
          orElse: () => const MapEntry('/', 0),
        )
        .value;

    return Scaffold(
      body: child,
      bottomNavigationBar: showBottomNav
          ? BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) {
                switch (index) {
                  case 0:
                    context.go('/programmes');
                    break;
                  case 1:
                    context.go('/texts');
                    break;
                  case 2:
                    context.go('/calendar');
                    break;
                  // case 3:
                  //   context.go('/about');
                  //   break;
                }
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.1),
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.list_alt_outlined),
                  label: 'Programmes',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.book_outlined),
                  label: 'Écrits',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.calendar_today_outlined),
                  label: 'Calendrier',
                ),
                // BottomNavigationBarItem(
                //   icon: Icon(Icons.info_outline),
                //   label: 'À propos',
                // ),
              ],
            )
          : null,
    );
  }
}
