import 'package:go_router/go_router.dart';
import 'package:temple_programme/app/app_shell.dart';

import '../features/home/home_screen.dart';
import '../features/programmes/programmes_screen.dart';
import '../features/texts/texts_screen.dart';
import '../features/calendar/calendar_screen.dart';

// final GoRouter appRouter = GoRouter(
//   initialLocation: '/',
//   routes: [
//     ShellRoute(
//       builder: (context, state, child) => AppShell(state: state, child: child),
//       routes: [
//         GoRoute(
//           path: '/',
//           name: 'home',
//           builder: (context, state) => const HomeScreen(),
//         ),
//         GoRoute(
//           path: '/programmes',
//           name: 'programmes',
//           builder: (context, state) => const ProgrammesScreen(),
//         ),
//         GoRoute(
//           path: '/texts',
//           name: 'texts',
//           builder: (context, state) => const TextsScreen(),
//         ),
//         GoRoute(
//           path: '/calendar',
//           name: 'calendar',
//           builder: (context, state) => const CalendarScreen(),
//         ),
//         GoRoute(
//           path: '/about',
//           name: 'about',
//           builder: (context, state) => const AboutScreen(),
//         ),
//         GoRoute(
//           path: '/settings',
//           name: 'settings',
//           builder: (context, state) => const SettingsScreen(),
//         ),
//       ],
//     ),
//   ],
// );

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        // AppShell enveloppe toutes les pages sauf l'accueil
        return AppShell(state: state, child: child);
      },
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/programmes',
          builder: (context, state) => const ProgrammesScreen(),
        ),
        GoRoute(
          path: '/texts',
          builder: (context, state) => const TextsScreen(),
        ),
        GoRoute(
          path: '/calendar',
          builder: (context, state) => const CalendarScreen(),
        ),
        // GoRoute(
        //   path: '/about',
        //   builder: (context, state) => const AboutScreen(),
        // ),
      ],
    ),
  ],
);
