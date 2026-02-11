import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/casos_mock.dart';

class DetalleCasoGestorScreen extends ConsumerWidget {
  final String id;
  const DetalleCasoGestorScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final casos = ref.watch(bandejaGestorProvider);
    final caso = casos.firstWhere((c) => c.id == id);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del caso"),
        actions: [
          IconButton(
            tooltip: "Checklist",
            icon: const Icon(Icons.checklist),
            onPressed: () => context.push("/gestor/caso/$id/checklist"),
          ),
          IconButton(
            tooltip: "Validación documentos",
            icon: const Icon(Icons.attach_file),
            onPressed: () => context.push("/gestor/caso/$id/validacion"),
          ),
          IconButton(
            tooltip: "Crear observación",
            icon: const Icon(Icons.add_comment),
            onPressed: () => context.push("/gestor/caso/$id/observacion"),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _header(caso),
          const SizedBox(height: 12),
          _dataCard(caso.data),
          const SizedBox(height: 12),
          _acciones(context),
        ],
      ),
    );
  }

  Widget _header(MockCasoGestor c) {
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
            child: Icon(
              c.tipo == "SOLICITUD" ? Icons.person : Icons.groups,
              color: SenaColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.solicitante,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Código: ${c.id}",
                  style: const TextStyle(color: SenaColors.mutedText),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      label: Text(c.estado),
                      backgroundColor: SenaColors.bgDark,
                    ),
                    Chip(
                      label: Text(c.requestType),
                      backgroundColor: SenaColors.bgDark,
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
            "Datos enviados",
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
            width: 160,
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
            icon: const Icon(Icons.checklist),
            label: const Text("Ir a checklist de revisión"),
            onPressed: () => context.push("/gestor/caso/$id/checklist"),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.attach_file),
            label: const Text("Validar documentos"),
            onPressed: () => context.push("/gestor/caso/$id/validacion"),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.add_comment),
            label: const Text("Crear observación"),
            onPressed: () => context.push("/gestor/caso/$id/observacion"),
          ),
        ),
      ],
    );
  }
}
