import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/casos_mock.dart';

/// Bandeja de casos para el rol GESTOR SENA.
/// Muestra casos según el tipo:
/// - "SOLICITUD" (campesino / productor)
/// - "PROYECTO" (asociación)
class BandejaCasosScreen extends ConsumerWidget {
  final String tipo; // "SOLICITUD" | "PROYECTO"

  const BandejaCasosScreen({super.key, required this.tipo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final casosAll = ref.watch(bandejaGestorProvider);

    // Filtrar por tipo
    final casos = casosAll.where((c) => c.tipo == tipo).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          tipo == "SOLICITUD" ? "Bandeja - Solicitudes" : "Bandeja - Proyectos",
        ),
      ),
      body:
          casos.isEmpty
              ? const Center(
                child: Text(
                  "No hay casos para mostrar",
                  style: TextStyle(color: SenaColors.mutedText),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: casos.length,
                itemBuilder: (_, i) {
                  final c = casos[i];

                  return Card(
                    color: SenaColors.surface,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        c.solicitante,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            "${c.estado} · ${c.requestType}",
                            style: const TextStyle(color: SenaColors.mutedText),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Código: ${c.id}",
                            style: const TextStyle(
                              color: SenaColors.mutedText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push("/gestor/caso/${c.id}"),
                    ),
                  );
                },
              ),
    );
  }
}
