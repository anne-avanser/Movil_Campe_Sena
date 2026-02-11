import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/solicitudes_provider.dart';

class MisSolicitudesScreen extends ConsumerWidget {
  const MisSolicitudesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final solicitudes = ref.watch(solicitudesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis solicitudes"),
        actions: [
          IconButton(
            onPressed: () => context.push("/crear/tipo"),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child:
            solicitudes.isEmpty
                ? const Center(child: Text("No tienes solicitudes."))
                : ListView.separated(
                  itemCount: solicitudes.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final s = solicitudes[index];
                    final municipio = (s.data["municipio"] ?? "").toString();
                    final actividad =
                        (s.data["actividad_principal"] ?? "").toString();

                    return InkWell(
                      onTap: () => context.push("/solicitud/${s.id}"),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: SenaColors.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: SenaColors.bgDark,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: SenaColors.primary.withOpacity(.35),
                                ),
                              ),
                              child: Icon(
                                s.tipoSolicitud == "CAPACITACION"
                                    ? Icons.school
                                    : Icons.agriculture,
                                color: SenaColors.primary,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${s.id} • ${s.tipoSolicitud}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "$municipio • $actividad",
                                    style: const TextStyle(
                                      color: SenaColors.mutedText,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    children: [
                                      _chipEstado(s.estado),
                                      if (s.offlinePending) _chipPendiente(),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: SenaColors.mutedText,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      ),
    );
  }

  Widget _chipEstado(String estado) {
    Color c = Colors.grey;
    if (estado == "EN_REVISION") c = Colors.blue;
    if (estado == "EN_AJUSTES") c = Colors.orange;
    if (estado == "VALIDADA") c = Colors.green;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: SenaColors.bgDark,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: c.withOpacity(.6)),
      ),
      child: Text(estado, style: TextStyle(fontSize: 12, color: c)),
    );
  }

  Widget _chipPendiente() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF2E2A16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.amber.withOpacity(.6)),
      ),
      child: const Text(
        "PENDIENTE ENVÍO",
        style: TextStyle(fontSize: 12, color: Colors.amber),
      ),
    );
  }
}
