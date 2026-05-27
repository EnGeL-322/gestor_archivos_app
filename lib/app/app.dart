import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/favorites/data/datasources/favorites_local_datasource.dart';
import '../features/favorites/domain/usecases/add_favorite.dart';
import '../features/favorites/domain/usecases/get_favorites.dart';
import '../features/favorites/domain/usecases/remove_favorite.dart';
import '../features/favorites/presentation/providers/favorites_provider.dart';
import '../features/file_explorer/data/datasources/local_file_datasource.dart';
import '../features/file_explorer/data/repositories/file_repository_impl.dart';
import '../features/file_explorer/domain/usecases/copy_file.dart';
import '../features/file_explorer/domain/usecases/create_folder.dart';
import '../features/file_explorer/domain/usecases/delete_file.dart';
import '../features/file_explorer/domain/usecases/get_file_details.dart';
import '../features/file_explorer/domain/usecases/get_files.dart';
import '../features/file_explorer/domain/usecases/move_file.dart';
import '../features/file_explorer/domain/usecases/open_file.dart';
import '../features/file_explorer/domain/usecases/rename_file.dart';
import '../features/file_explorer/presentation/providers/file_explorer_provider.dart';
import '../features/permissions/data/services/permission_service_impl.dart';
import '../features/permissions/domain/usecases/check_storage_permission.dart';
import '../features/permissions/domain/usecases/request_storage_permission.dart';
import '../features/permissions/presentation/providers/permission_provider.dart';
import '../features/recent_files/domain/usecases/get_recent_files.dart';
import '../features/recent_files/presentation/providers/recent_files_provider.dart';
import '../features/search/domain/usecases/search_files.dart';
import '../features/search/presentation/providers/search_provider.dart';
import '../features/settings/presentation/providers/settings_provider.dart';
import '../features/storage_analysis/domain/usecases/analyze_storage.dart';
import '../features/storage_analysis/presentation/providers/storage_analysis_provider.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

class SacFileManagerApp extends StatelessWidget {
  const SacFileManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final fileRepository = FileRepositoryImpl(LocalFileDatasource());
    final favoritesDatasource = FavoritesLocalDatasource();
    final permissionRepository = PermissionServiceImpl();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PermissionProvider(
            checkStoragePermission: CheckStoragePermission(permissionRepository),
            requestStoragePermission: RequestStoragePermission(permissionRepository),
          )..check(),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => FileExplorerProvider(
            getFiles: GetFiles(fileRepository),
            openFileUseCase: OpenFile(fileRepository),
            createFolderUseCase: CreateFolder(fileRepository),
            renameFileUseCase: RenameFile(fileRepository),
            deleteFileUseCase: DeleteFile(fileRepository),
            copyFileUseCase: CopyFile(fileRepository),
            moveFileUseCase: MoveFile(fileRepository),
            getFileDetailsUseCase: GetFileDetails(fileRepository),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => SearchProvider(searchFilesUseCase: SearchFiles(fileRepository)),
        ),
        ChangeNotifierProvider(
          create: (_) => RecentFilesProvider(getRecentFiles: GetRecentFiles(fileRepository)),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(
            addFavorite: AddFavorite(favoritesDatasource),
            removeFavorite: RemoveFavorite(favoritesDatasource),
            getFavorites: GetFavorites(favoritesDatasource),
          )..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => StorageAnalysisProvider(
            analyzeStorage: AnalyzeStorage(fileRepository),
          ),
        ),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp.router(
            title: 'SAC File Manager',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
