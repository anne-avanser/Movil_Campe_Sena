import 'dart:io';

import 'package:flutter/material.dart';

import '../../../app/colors.dart';
import '../../../shared/services/document_picker_service.dart';

class DocumentosProyectoScreen extends StatefulWidget {
  final String id;
  const DocumentosProyectoScreen({super.key, required this.id});

  @override
  State<DocumentosProyectoScreen> createState() =>
      _DocumentosProyectoScreenState();
}

class _DocumentosProyectoScreenState extends State<DocumentosProyectoScreen> {
  final picker = DocumentPickerService();

  File? certExistencia; // requerido
  File? docRepresentante; // requerido
  File? estatutos; // opcional
  File? actaConformacion; // opcional
  final List<File> evidencias = []; // opcional

  @override
  Widget build(BuildContext context) {
    final faltanRequeridos = certExistencia == null || docRepresentante == null;

    return Scaffold(
      appBar: AppBar(title: Text("Documentos del proyecto • ${widget.id}")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoBox(
              "Adjunta documentos de la asociación. Puedes elegir PDF o tomar foto. "
              "Por ahora se guardan en el celular (UI).",
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView(
                children: [
                  _docCard(
                    title: "Certificado de existencia (obligatorio)",
                    requiredDoc: true,
                    file: certExistencia,
                    onPickPdf: () async {
                      final f = await picker.pickPdf();
                      if (f != null) setState(() => certExistencia = f);
                    },
                    onTakePhoto: () async {
                      final f = await picker.takePhoto();
                      if (f != null) setState(() => certExistencia = f);
                    },
                    onRemove:
                        certExistencia == null
                            ? null
                            : () => setState(() => certExistencia = null),
                  ),
                  const SizedBox(height: 10),

                  _docCard(
                    title: "Documento del representante legal (obligatorio)",
                    requiredDoc: true,
                    file: docRepresentante,
                    onPickPdf: () async {
                      final f = await picker.pickPdf();
                      if (f != null) setState(() => docRepresentante = f);
                    },
                    onTakePhoto: () async {
                      final f = await picker.takePhoto();
                      if (f != null) setState(() => docRepresentante = f);
                    },
                    onRemove:
                        docRepresentante == null
                            ? null
                            : () => setState(() => docRepresentante = null),
                  ),
                  const SizedBox(height: 10),

                  _docCard(
                    title: "Estatutos (opcional)",
                    requiredDoc: false,
                    file: estatutos,
                    onPickPdf: () async {
                      final f = await picker.pickPdf();
                      if (f != null) setState(() => estatutos = f);
                    },
                    onTakePhoto: () async {
                      final f = await picker.takePhoto();
                      if (f != null) setState(() => estatutos = f);
                    },
                    onRemove:
                        estatutos == null
                            ? null
                            : () => setState(() => estatutos = null),
                  ),
                  const SizedBox(height: 10),

                  _docCard(
                    title: "Acta de conformación (opcional)",
                    requiredDoc: false,
                    file: actaConformacion,
                    onPickPdf: () async {
                      final f = await picker.pickPdf();
                      if (f != null) setState(() => actaConformacion = f);
                    },
                    onTakePhoto: () async {
                      final f = await picker.takePhoto();
                      if (f != null) setState(() => actaConformacion = f);
                    },
                    onRemove:
                        actaConformacion == null
                            ? null
                            : () => setState(() => actaConformacion = null),
                  ),
                  const SizedBox(height: 10),

                  _multiCard(
                    title: "Evidencias / fotos del proyecto (opcional)",
                    files: evidencias,
                    onAddPhoto: () async {
                      final f = await picker.takePhoto();
                      if (f != null) setState(() => evidencias.add(f));
                    },
                    onRemoveLast:
                        evidencias.isEmpty
                            ? null
                            : () => setState(() => evidencias.removeLast()),
                  ),

                  if (faltanRequeridos) ...[
                    const SizedBox(height: 10),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "⚠ Faltan documentos obligatorios.",
                        style: TextStyle(
                          color: Color(0xFFFF6B6B),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (faltanRequeridos) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Faltan documentos obligatorios."),
                      ),
                    );
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Documentos listos (UI).")),
                  );
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text("Confirmar documentos"),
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

  Widget _docCard({
    required String title,
    required bool requiredDoc,
    required File? file,
    required VoidCallback onPickPdf,
    required VoidCallback onTakePhoto,
    VoidCallback? onRemove,
  }) {
    final status =
        file == null ? "Pendiente" : "Adjunto ✓ (${file.path.split("/").last})";

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:
              requiredDoc
                  ? (file == null
                      ? const Color(0xFFFF6B6B).withOpacity(.45)
                      : SenaColors.primary.withOpacity(.35))
                  : Colors.white12,
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.description, color: SenaColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: const TextStyle(color: SenaColors.mutedText),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: "Elegir PDF",
            onPressed: onPickPdf,
            icon: const Icon(Icons.picture_as_pdf),
          ),
          IconButton(
            tooltip: "Tomar foto",
            onPressed: onTakePhoto,
            icon: const Icon(Icons.photo_camera),
          ),
          IconButton(
            tooltip: "Quitar",
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }

  Widget _multiCard({
    required String title,
    required List<File> files,
    required VoidCallback onAddPhoto,
    VoidCallback? onRemoveLast,
  }) {
    final status =
        files.isEmpty ? "Sin evidencias" : "${files.length} archivo(s) ✓";

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          const Icon(Icons.photo_library_outlined, color: SenaColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: const TextStyle(color: SenaColors.mutedText),
                ),
                if (files.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    "Último: ${files.last.path.split("/").last}",
                    style: const TextStyle(
                      color: SenaColors.mutedText,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            tooltip: "Tomar foto",
            onPressed: onAddPhoto,
            icon: const Icon(Icons.photo_camera),
          ),
          IconButton(
            tooltip: "Quitar última",
            onPressed: onRemoveLast,
            icon: const Icon(Icons.remove_circle_outline),
          ),
        ],
      ),
    );
  }
}
