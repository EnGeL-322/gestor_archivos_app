import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/config/app_config.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../providers/permission_provider.dart';

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PermissionProvider>(
      builder: (context, provider, _) {
        if (provider.hasPermission) {
          WidgetsBinding.instance.addPostFrameCallback((_) => context.go('/home'));
        }
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_copy, size: 82, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 20),
                  Text(AppConfig.appName, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 12),
                  const Text(
                    'Para navegar, abrir y organizar archivos locales necesitamos permisos de almacenamiento.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: provider.isLoading ? 'Solicitando...' : 'Permitir acceso',
                    icon: Icons.lock_open,
                    onPressed: provider.isLoading ? null : provider.request,
                  ),
                  const SizedBox(height: 16),
                  TextButton(onPressed: () => context.go('/home'), child: const Text('Continuar en modo limitado')),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
