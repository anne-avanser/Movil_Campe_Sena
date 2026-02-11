import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../../../app/theme_mode_provider.dart';
import '../../../shared/state/offline_provider.dart';
import '../state/proyectos_mock.dart';

class HomeAsociacionScreen extends ConsumerWidget {
  const HomeAsociacionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proyectos = ref.watch(proyectosAsociacionProvider);
    final isOnline = ref.watch(offlineProvider);
    final themeMode = ref.watch(themeModeProvider);

    int borrador = proyectos.where((p) => p.estado == "BORRADOR").length;
    int revision = proyectos.where((p) => p.estado == "EN_REVISION").length;
    int ajustes = proyectos.where((p) => p.estado == "EN_AJUSTES").length;

    IconData themeIcon =
        themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
              decoration: const BoxDecoration(
                color: SenaColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(22),
                  bottomRight: Radius.circular(22),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isOnline ? Icons.wifi : Icons.wifi_off,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isOnline ? "Conectado" : "Sin conexión",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(themeIcon, color: Colors.white),
                            onPressed: () {
                              ref.read(themeModeProvider.notifier).state =
                                  themeMode == ThemeMode.dark
                                      ? ThemeMode.light
                                      : ThemeMode.dark;
                            },
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.notifications,
                              color: Colors.white,
                            ),
                            onPressed: () => context.push("/notificaciones"),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Asociación",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const Text(
                    "AgroVerde",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Indicadores
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: SenaColors.surface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    _miniStat("Borrador", borrador, Colors.amber),
                    const SizedBox(width: 8),
                    _miniStat("Revisión", revision, Colors.blue),
                    const SizedBox(width: 8),
                    _miniStat("Ajustes", ajustes, Colors.orange),
                  ],
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _actionCard(
                    context,
                    title: "Crear nuevo proyecto",
                    subtitle: "Registrar proyecto colectivo",
                    icon: Icons.add,
                    primary: true,
                    onTap: () => context.push("/asociacion/proyectos/crear"),
                  ),
                  const SizedBox(height: 12),
                  _actionCard(
                    context,
                    title: "Mis proyectos",
                    subtitle: "Ver proyectos registrados",
                    icon: Icons.description,
                    onTap: () => context.push("/asociacion/proyectos"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(String label, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: SenaColors.bgDark,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              "$count",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: SenaColors.mutedText),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    bool primary = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: primary ? SenaColors.primary : SenaColors.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: primary ? Colors.white : SenaColors.primary,
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: primary ? Colors.white : SenaColors.textOnDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: primary ? Colors.white70 : SenaColors.mutedText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
