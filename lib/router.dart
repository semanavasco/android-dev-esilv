import 'package:go_router/go_router.dart';
import 'package:green_track/pages/results_page/results_page.dart';
import 'package:green_track/pages/wizard_page/wizard_page.dart';

GoRouter getRouter() {
  return GoRouter(
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (_, _) => const WizardPage()),
      GoRoute(path: '/results', builder: (_, _) => const ResultsPage()),
    ],
  );
}
