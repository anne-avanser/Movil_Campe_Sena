import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../../../app/theme_mode_provider.dart';
import '../../../shared/state/offline_provider.dart';

class HomeGestorScreen extends ConsumerWidget {
  const HomeGestorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOnline = ref.watch(offlineProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestor SENA"),
        actions: [
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).state =
                  themeMode == ThemeMode.dark
                      ? ThemeMode.light
                      : ThemeMode.dark;
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _card(
            context,
            title: "Solicitudes",
            subtitle: "Casos individuales",
            icon: Icons.person,
            onTap: () => context.push("/gestor/bandeja?tipo=SOLICITUD"),
          ),
          const SizedBox(height: 12),
          _card(
            context,
            title: "Proyectos",
            subtitle: "Casos asociativos",
            icon: Icons.groups,
            onTap: () => context.push("/gestor/bandeja?tipo=PROYECTO"),
          ),
          const SizedBox(height: 20),
          Text(
            isOnline ? "Conectado" : "Sin conexión",
            style: TextStyle(color: isOnline ? Colors.green : Colors.orange),
          ),
        ],
      ),
    );
  }

  Widget _card(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: SenaColors.surface,
      child: ListTile(
        leading: Icon(icon, color: SenaColors.primary),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: SenaColors.mutedText),
        ),
        onTap: onTap,
      ),
    );
  }
}
