import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/colors.dart';

class ValidacionDocumentosScreen extends ConsumerStatefulWidget {
  final String id;
  const ValidacionDocumentosScreen({super.key, required this.id});

  @override
  ConsumerState<ValidacionDocumentosScreen> createState() =>
      _ValidacionDocumentosScreenState();
}

class _ValidacionDocumentosScreenState
    extends ConsumerState<ValidacionDocumentosScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock local (UI): lista de docs. Luego esto viene del backend.
  // El gestor NO sube, solo valida.
  late List<_DocValidacion> docs;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    docs = [
      _DocValidacion(
        id: "DOC-1",
        categoria: "IDENTIDAD",
        nombre: "cedula_juan.pdf",
        estadoCarga: "Cargado",
      ),
      _DocValidacion(
        id: "DOC-2",
        categoria: "EVIDENCIA_PRODUCTIVA",
        nombre: "foto_cultivo.jpg",
        estadoCarga: "Cargado",
      ),
      _DocValidacion(
        id: "DOC-3",
        categoria: "IDEA_PROYECTO",
        nombre: "idea_secado.pdf",
        estadoCarga: "Cargado",
      ),
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (final d in docs) {
      d.notaCtrl.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = docs.length;
    final validados = docs.where((d) => d.resultado != null).length;
    final pendientes = total - validados;

    final docsPendientes = docs.where((d) => d.resultado == null).toList();
    final docsValidados = docs.where((d) => d.resultado != null).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Validación • ${widget.id}"),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: "Pendientes ($pendientes)"),
            Tab(text: "Validados ($validados)"),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoBox(
              "Como Gestor SENA, aquí validas documentos. "
              "Marca cada uno como válido o no válido y deja una nota si hace falta.",
            ),
            const SizedBox(height: 12),

            // Resumen rápido
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: SenaColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  Expanded(child: _miniStat("Total", "$total")),
                  const SizedBox(width: 8),
                  Expanded(child: _miniStat("Validados", "$validados")),
                  const SizedBox(width: 8),
                  Expanded(child: _miniStat("Pendientes", "$pendientes")),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // -------- Tab 1: Pendientes --------
                  _listaDocs(
                    docsPendientes,
                    emptyText: "No tienes documentos pendientes por validar.",
                  ),

                  // -------- Tab 2: Validados --------
                  _listaDocs(
                    docsValidados,
                    emptyText: "Aún no has validado documentos.",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () => _guardarValidacion(context),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text("Guardar validación"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: SenaColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Acciones ----------------

  void _guardarValidacion(BuildContext context) {
    // Regla MVP: no guardar si hay pendientes
    final faltan = docs.where((d) => d.resultado == null).length;
    if (faltan > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Faltan $faltan documento(s) por validar.")),
      );
      _tabController.animateTo(0);
      return;
    }

    // Regla MVP: si hay NO válido, debe tener nota
    final sinNota =
        docs
            .where(
              (d) => d.resultado == false && d.notaCtrl.text.trim().isEmpty,
            )
            .length;
    if (sinNota > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Hay documentos NO válidos sin nota. Agrega una explicación.",
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Validación guardada (UI demo).")),
    );
    Navigator.pop(context);
  }

  Future<void> _verDocumento(BuildContext context, _DocValidacion doc) async {
    // UI demo: mostramos un “preview” básico.
    // Cuando tengas backend real: abrir URL (pdf/imagen) con open_filex o url_launcher.
    await showModalBottomSheet(
      context: context,
      backgroundColor: SenaColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.visibility, color: SenaColors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Vista previa (UI)",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _kv("Categoría", doc.categoria),
              _kv("Archivo", doc.nombre),
              _kv("Estado", doc.estadoCarga),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SenaColors.bgDark,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Text(
                  "Aquí se mostrará el PDF/imagen cuando tengamos URL real del backend.",
                  style: TextStyle(color: SenaColors.mutedText),
                ),
              ),
              const SizedBox(height: 14),
            ],
          ),
        );
      },
    );
  }

  Widget _kv(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(k, style: const TextStyle(color: SenaColors.mutedText)),
          ),
          Expanded(child: Text(v.isEmpty ? "—" : v)),
        ],
      ),
    );
  }

  // ---------------- UI ----------------

  Widget _listaDocs(List<_DocValidacion> lista, {required String emptyText}) {
    if (lista.isEmpty) {
      return Center(
        child: Text(
          emptyText,
          style: const TextStyle(color: SenaColors.mutedText),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: lista.length,
      itemBuilder: (_, i) => _docCard(lista[i]),
    );
  }

  Widget _infoBox(String text) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: SenaColors.mutedText),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: SenaColors.mutedText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniStat(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: SenaColors.bgDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: SenaColors.textOnDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: SenaColors.mutedText),
          ),
        ],
      ),
    );
  }

  Widget _docCard(_DocValidacion d) {
    final resultado = d.resultado; // null | true | false

    Color borde;
    if (resultado == null) {
      borde = Colors.white12;
    } else if (resultado == true) {
      borde = SenaColors.primary.withOpacity(.45);
    } else {
      borde = const Color(0xFFFF6B6B).withOpacity(.55);
    }

    String estadoTexto;
    if (resultado == null) {
      estadoTexto = "Pendiente de validar";
    } else if (resultado == true) {
      estadoTexto = "Válido ✓";
    } else {
      estadoTexto = "No válido ✗";
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borde),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Encabezado + "Ver documento"
          Row(
            children: [
              const Icon(Icons.description, color: SenaColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.categoria,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      d.nombre,
                      style: const TextStyle(color: SenaColors.mutedText),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: "Ver documento",
                onPressed: () => _verDocumento(context, d),
                icon: const Icon(Icons.visibility, color: SenaColors.mutedText),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Estado carga + estado validación
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: SenaColors.bgDark,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.white12),
                ),
                child: Text(
                  d.estadoCarga,
                  style: const TextStyle(
                    fontSize: 11,
                    color: SenaColors.mutedText,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                "• $estadoTexto",
                style: TextStyle(
                  color:
                      resultado == false
                          ? const Color(0xFFFF6B6B)
                          : SenaColors.mutedText,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Acciones de validación (solo gestor)
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() => d.resultado = true);
                    // Si lo marcó válido, nota no es obligatoria (pero se conserva si la escribió)
                  },
                  icon: const Icon(Icons.check),
                  label: const Text("Válido"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => d.resultado = false),
                  icon: const Icon(Icons.close),
                  label: const Text("No válido"),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Nota (recomendada/obligatoria si NO válido)
          TextField(
            controller: d.notaCtrl,
            maxLines: 2,
            decoration: InputDecoration(
              labelText:
                  (resultado == false)
                      ? "Nota (obligatoria si no es válido)"
                      : "Nota (opcional)",
              hintText: "Ej: El PDF está borroso. Vuelve a cargarlo…",
            ),
            onChanged: (_) => setState(() {}),
          ),

          // Mensaje si NO válido y sin nota
          if (resultado == false && d.notaCtrl.text.trim().isEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              "Escribe una nota para explicar qué debe corregir.",
              style: TextStyle(
                color: Color(0xFFFF6B6B),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Modelo local UI
class _DocValidacion {
  final String id;
  final String categoria;
  final String nombre;
  final String estadoCarga;

  // null = pendiente, true = válido, false = no válido
  bool? resultado;

  final TextEditingController notaCtrl = TextEditingController();

  _DocValidacion({
    required this.id,
    required this.categoria,
    required this.nombre,
    required this.estadoCarga,
  });
}
