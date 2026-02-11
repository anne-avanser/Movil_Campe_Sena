import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/proyectos_mock.dart';

class DetalleProyectoScreen extends ConsumerWidget {
  final String id;
  const DetalleProyectoScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proyectos = ref.watch(proyectosAsociacionProvider);
    final proyecto = proyectos.firstWhere((p) => p.id == id);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del proyecto"),
        actions: [
          IconButton(
            tooltip: "Documentos",
            icon: const Icon(Icons.attach_file),
            onPressed:
                () => context.push("/asociacion/proyecto/$id/documentos"),
          ),
          IconButton(
            tooltip: "Observaciones",
            icon: const Icon(Icons.chat_bubble_outline),
            onPressed:
                () => context.push("/asociacion/proyecto/$id/observaciones"),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _headerCard(proyecto),
          const SizedBox(height: 12),
          _dataCard(proyecto.data),
          const SizedBox(height: 12),
          _acciones(context),
        ],
      ),
    );
  }

  Widget _headerCard(MockProyecto p) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: SenaColors.bgDark,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.groups, color: SenaColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.nombre,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${p.municipio} · ${p.actividadPrincipal}",
                  style: const TextStyle(color: SenaColors.mutedText),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      label: Text(p.estado),
                      backgroundColor: SenaColors.bgDark,
                    ),
                    if (p.offlinePending)
                      const Chip(
                        label: Text("Pendiente envío"),
                        backgroundColor: Color(0xFF2E2A16),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dataCard(Map<String, dynamic> data) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Información registrada",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...data.entries.map((e) => _kv(e.key, "${e.value}")),
        ],
      ),
    );
  }

  Widget _kv(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(k, style: const TextStyle(color: SenaColors.mutedText)),
          ),
          Expanded(child: Text(v.isEmpty ? "—" : v)),
        ],
      ),
    );
  }

  Widget _acciones(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.attach_file),
            label: const Text("Ver / adjuntar documentos"),
            onPressed:
                () => context.push("/asociacion/proyecto/$id/documentos"),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text("Ver observaciones"),
            onPressed:
                () => context.push("/asociacion/proyecto/$id/observaciones"),
          ),
        ),
      ],
    );
  }
}
