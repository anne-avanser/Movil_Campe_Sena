import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../../../app/theme_mode_provider.dart';

// Para simular online/offline (lo sigues manejando desde tu provider actual)
import '../state/solicitudes_provider.dart';

// OFFLINE (Hive)
import '../../../shared/offline/providers/solicitudes_offline_provider.dart';

class HomeCampesinoScreen extends ConsumerWidget {
  const HomeCampesinoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final solicitudes = ref.watch(solicitudesOfflineProvider);
    final isOnline = ref.watch(offlineProvider);

    // Para el botón de modo oscuro/claro
    final mode = ref.watch(themeModeProvider);

    IconData themeIcon;
    String themeTooltip;

    if (mode == ThemeMode.dark) {
      themeIcon = Icons.light_mode;
      themeTooltip = "Cambiar a modo claro";
    } else if (mode == ThemeMode.light) {
      themeIcon = Icons.dark_mode;
      themeTooltip = "Cambiar a modo oscuro";
    } else {
      themeIcon = Icons.brightness_auto;
      themeTooltip = "Modo automático";
    }

    int borrador = solicitudes.where((s) => s.estado == "BORRADOR").length;
    int revision = solicitudes.where((s) => s.estado == "EN_REVISION").length;
    int ajustes = solicitudes.where((s) => s.estado == "EN_AJUSTES").length;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header tipo V0
            Container(
              width: double.infinity,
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
                  // Barra estado + acciones (wifi + tema + campana)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Estado conexión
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

                      // Acciones derecha: tema + notificaciones (campana)
                      Row(
                        children: [
                          // BOTÓN MODO OSCURO/CLARO
                          IconButton(
                            tooltip: themeTooltip,
                            onPressed: () {
                              final next = switch (mode) {
                                ThemeMode.system => ThemeMode.dark,
                                ThemeMode.dark => ThemeMode.light,
                                ThemeMode.light => ThemeMode.system,
                              };
                              ref.read(themeModeProvider.notifier).state = next;
                            },
                            icon: Icon(themeIcon, color: Colors.white),
                          ),

                          // Campana: NOTIFICACIONES
                          IconButton(
                            onPressed: () => context.push("/notificaciones"),
                            icon: const Icon(
                              Icons.notifications,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),
                  const Text(
                    "Buenos días,",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const Text(
                    "Juan Carlos Pérez",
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
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: SenaColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Estado de mis solicitudes",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _miniStat(context, "Borrador", borrador, Colors.amber),
                        const SizedBox(width: 8),
                        _miniStat(context, "Revisión", revision, Colors.blue),
                        const SizedBox(width: 8),
                        _miniStat(context, "Ajustes", ajustes, Colors.orange),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Acciones
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  const Text(
                    "¿Qué desea hacer?",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  _actionCard(
                    context,
                    title: "Crear nueva solicitud",
                    subtitle: "Iniciar un nuevo trámite",
                    icon: Icons.add,
                    primary: true,
                    onTap: () => context.push("/crear/tipo"),
                  ),
                  const SizedBox(height: 10),

                  _actionCard(
                    context,
                    title: "Mis solicitudes",
                    subtitle: "Ver todas mis solicitudes",
                    icon: Icons.description,
                    onTap: () => context.push("/solicitudes"),
                  ),
                  const SizedBox(height: 10),

                  //  Mis documentos (pantalla documentos)
                  _actionCard(
                    context,
                    title: "Mis documentos",
                    subtitle: "Ver y cargar documentos",
                    icon: Icons.folder_open,
                    onTap: () => context.push("/solicitud/DOCS/documentos"),
                  ),

                  const SizedBox(height: 14),

                  if (!isOnline)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E2A16),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.amber.withOpacity(.4)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info, color: Colors.amber),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "Modo sin conexión: tus cambios se guardan en el celular y se enviarán cuando haya internet.",
                              style: TextStyle(
                                color: Colors.amberAccent,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Simular conexión offline/online (solo UI)
                  OutlinedButton(
                    onPressed:
                        () =>
                            ref.read(offlineProvider.notifier).state =
                                !isOnline,
                    child: Text(
                      isOnline
                          ? "Simular SIN conexión"
                          : "Simular CON conexión",
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Sync demo (solo cambia pendingSync a false)
                  OutlinedButton.icon(
                    onPressed: () async {
                      await ref
                          .read(solicitudesOfflineProvider.notifier)
                          .syncAllMock();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Sincronización simulada ✅"),
                        ),
                      );
                    },
                    icon: const Icon(Icons.sync),
                    label: const Text("Sincronizar ahora (demo)"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(BuildContext context, String label, int count, Color color) {
    return Expanded(
      child: InkWell(
        onTap: () => context.push("/solicitudes"),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: SenaColors.bgDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(.35)),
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
                style: const TextStyle(
                  fontSize: 11,
                  color: SenaColors.mutedText,
                ),
              ),
            ],
          ),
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
    int? badge,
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
          border: Border.all(
            color: primary ? SenaColors.primary : Colors.white12,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: primary ? Colors.white24 : SenaColors.bgDark,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: primary ? Colors.white : SenaColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primary ? Colors.white : SenaColors.textOnDark,
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              "$badge",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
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
