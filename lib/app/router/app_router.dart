import 'package:go_router/go_router.dart';

import '../../features/favorites/presentation/screens/favorites_screen.dart';
import '../../features/file_explorer/presentation/screens/file_explorer_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/permissions/presentation/screens/permission_screen.dart';
import '../../features/recent_files/presentation/screens/recent_files_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/storage_analysis/presentation/screens/storage_analysis_screen.dart';

class AppRouter {
  const AppRouter._();

  static final router = GoRouter(
    initialLocation: '/permissions',
    routes: [
      GoRoute(path: '/', redirect: (context, state) => '/home'),
      GoRoute(path: '/permissions', builder: (context, state) => const PermissionScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/explorer', builder: (_, state) => FileExplorerScreen(initialPath: state.uri.queryParameters['path'])),
      GoRoute(path: '/search', builder: (context, state) => const SearchScreen()),
      GoRoute(path: '/recent', builder: (context, state) => const RecentFilesScreen()),
      GoRoute(path: '/favorites', builder: (context, state) => const FavoritesScreen()),
      GoRoute(path: '/storage-analysis', builder: (context, state) => const StorageAnalysisScreen()),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
    ],
  );
}
