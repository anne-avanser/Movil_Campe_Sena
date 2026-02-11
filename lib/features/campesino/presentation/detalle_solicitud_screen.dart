import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/colors.dart';

// OFFLINE (Hive)
import '../../../shared/offline/providers/solicitudes_offline_provider.dart';

class DetalleSolicitudScreen extends ConsumerWidget {
  final String id;
  const DetalleSolicitudScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final solicitudes = ref.watch(solicitudesOfflineProvider);

    // Evita "Bad state: No element"
    final s = solicitudes.cast<dynamic>().firstWhere(
      (x) => x.id == id,
      orElse: () => null,
    );

    if (s == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Detalle • $id")),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "No se encontró la solicitud.\n\nPuede que no esté guardada aún o que se haya eliminado.",
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    //  Hive a veces devuelve Map<dynamic,dynamic>
    final data = _asStringKeyMap(s.data);

    return Scaffold(
      appBar: AppBar(title: Text("Detalle • ${s.id}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _header(s),
            const SizedBox(height: 12),

            const Text(
              "Resumen de la información",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            ..._prettyEntries(data).map((e) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SenaColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e.$1,
                      style: const TextStyle(color: SenaColors.mutedText),
                    ),
                    const SizedBox(height: 6),
                    Text(e.$2.isEmpty ? "—" : e.$2),
                  ],
                ),
              );
            }),

            const SizedBox(height: 8),

            //  Sección documentos (más clara)
            _docsSection(data),
          ],
        ),
      ),
    );
  }

  // ---------------- UI ----------------

  Widget _header(dynamic s) {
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
          Text(
            (s.tipoSolicitud ?? "").toString(),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _chip(
                "Estado: ${(s.estado ?? "").toString()}",
                SenaColors.primary,
              ),
              if ((s.pendingSync ?? false) == true)
                _chip("Pendiente de envío", Colors.amber),
            ],
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: SenaColors.bgDark,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(.6)),
      ),
      child: Text(text, style: TextStyle(fontSize: 12, color: color)),
    );
  }

  Widget _docsSection(Map<String, dynamic> data) {
    String get(String k) => (data[k] ?? "").toString().trim();

    final docId = get("documento_identidad_path");
    final idea = get("idea_proyecto_path");

    final evidencias = _asStringList(data["evidencias_paths"]);
    final otros = _asStringList(data["otros_docs_paths"]);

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
            "Documentos",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          _docLine(
            "Documento de identidad",
            docId.isEmpty ? "No adjuntó" : docId,
          ),
          const SizedBox(height: 6),
          _docLine(
            "Idea proyecto/capacitación",
            idea.isEmpty ? "No adjuntó" : idea,
          ),

          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),

          const Text(
            "Evidencias",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (evidencias.isEmpty)
            const Text(
              "No adjuntó evidencias",
              style: TextStyle(color: SenaColors.mutedText),
            )
          else
            ...evidencias.map((p) => _fileTile(p, icon: Icons.photo)),

          const SizedBox(height: 12),
          const Text(
            "Otros documentos",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (otros.isEmpty)
            const Text(
              "No adjuntó otros documentos",
              style: TextStyle(color: SenaColors.mutedText),
            )
          else
            ...otros.map((p) => _fileTile(p, icon: Icons.description)),
        ],
      ),
    );
  }

  Widget _docLine(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 160,
          child: Text(
            label,
            style: const TextStyle(color: SenaColors.mutedText),
          ),
        ),
        Expanded(child: Text(value.isEmpty ? "—" : value)),
      ],
    );
  }

  Widget _fileTile(String path, {required IconData icon}) {
    final name = path.split(RegExp(r"[\\/]+")).last;
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: SenaColors.primary),
      title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(path, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }

  // ---------------- data helpers ----------------

  Map<String, dynamic> _asStringKeyMap(dynamic raw) {
    if (raw is Map<String, dynamic>) return raw;

    if (raw is Map) {
      final out = <String, dynamic>{};
      for (final entry in raw.entries) {
        out[entry.key.toString()] = entry.value;
      }
      return out;
    }
    return <String, dynamic>{};
  }

  List<String> _asStringList(dynamic raw) {
    if (raw == null) return [];
    if (raw is List<String>) return raw;
    if (raw is List) return raw.map((e) => e.toString()).toList();
    return [];
  }

  List<(String, String)> _prettyEntries(Map<String, dynamic> data) {
    String get(String k) => (data[k] ?? "").toString();

    return [
      ("Documento", "${get("tipo_documento")} ${get("numero_documento")}"),
      ("Nombres", "${get("nombres")} ${get("apellidos")}"),
      ("Teléfono", get("telefono")),
      ("Correo", get("correo").isEmpty ? "No registró" : get("correo")),
      (
        "Departamento / Municipio",
        "${get("departamento")} / ${get("municipio")}",
      ),
      ("Vereda", get("vereda")),
      ("Dirección descriptiva", get("direccion_descriptiva")),
      ("Actividad principal", get("actividad_principal")),
      ("Tipo producción", get("tipo_produccion")),
      ("Años experiencia", get("anios_experiencia")),
      (
        "Área (ha)",
        get("area_cultivada_ha").isEmpty
            ? "No informó"
            : get("area_cultivada_ha"),
      ),
      (
        "Producción mensual",
        get("produccion_promedio_mensual").isEmpty
            ? "No informó"
            : get("produccion_promedio_mensual"),
      ),
      ("Tipo solicitud", get("tipo_solicitud")),
    ];
  }
}
